import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BackgroundEffectImages extends StatelessWidget {
  const BackgroundEffectImages({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      top: 30,
      left: 100,
      child: SvgPicture.string(
        '''
        <arrow_svg width="334" height="307" viewBox="0 0 334 307" fill="none" xmlns="http://www.w3.org/2000/arrow_svg">
          <g opacity="0.22">
            <line y1="-0.5" x2="287" y2="-0.5" transform="matrix(0 -1 -1 0 68 280)" stroke="black"/>
            <line y1="-0.5" x2="287" y2="-0.5" transform="matrix(0 -1 -1 0 191 280)" stroke="black"/>
            <line y1="-0.5" x2="287" y2="-0.5" transform="matrix(0 -1 -1 0 251 280)" stroke="black"/>
            <line y1="-0.5" x2="287" y2="-0.5" transform="matrix(0 -1 -1 0 311 280)" stroke="black"/>
            <line y1="-0.5" x2="409" y2="-0.5" transform="matrix(-1 0 0 1 433 239)" stroke="black"/>
            <line y1="-0.5" x2="409" y2="-0.5" transform="matrix(-1 0 0 1 433 128)" stroke="black"/>
            <line y1="-0.5" x2="409" y2="-0.5" transform="matrix(-1 0 0 1 433 17)" stroke="black"/>
            <line y1="-0.5" x2="409" y2="-0.5" transform="matrix(-1 0 0 1 433 71)" stroke="black"/>
            <line y1="-0.5" x2="409" y2="-0.5" transform="matrix(-1 0 0 1 433 182)" stroke="black"/>
            <line y1="-0.5" x2="287" y2="-0.5" transform="matrix(0 -1 -1 0 130 280)" stroke="black"/>
          </g>
        </arrow_svg>
        ''',
        fit: BoxFit.fill,
      ),
    );
  }
}

