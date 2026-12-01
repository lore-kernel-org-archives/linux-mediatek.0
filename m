Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE9A606A327
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 04:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k8085RgO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nbZdCQAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4MmHQJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=; b=k8085RgOqQvJ5G
	oo/9EY3TKr1/FhrxFa1zePbaUo2/5GPeUL/eUNWarFN+luIXGwUxrwZlB8pXdlx7TDU+k53smZzv4
	3DDiMwhGMXMlPo7kwKqir0UO9FfT0aeagzHUGvAWHapVza3gcGyRo302u/VflvPgxKTt2hxOd/Xqz
	9k8bFtVeJCg11ic12Cy4vJKM/DITZJoG5iumoSCdOoBpPipDCZp3wDUK6Oxeq5PpmJqDtmhFt//0Y
	zHsH+bLMAEUVP3KP6RNdmlQl2KhHQmQddTpWM2flHu2Ag4QZX8CjwIA8E4DwysO/+UR2H/OMR18nU
	9QadJWgiriWRe02gBy3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFPF-00000006Wxk-2DL6;
	Tue, 01 Dec 2026 04:23:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFOy-00000006Wix-0DwS
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 04:23:37 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8HX2580441
	for <linux-mediatek@lists.infradead.org>; Tue, 1 Dec 2026 04:23:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=; b=nbZdCQADtC4mmkRC
	3ccF0B5/PO6KuBZwee7RQiPkJGkgoKD51FyQvDGcLk3XqkAbbVAOsqlx/y/zFpyt
	nJUdJlBLtPd1Xee0bWWhOS3UoUl9cZt4uer3DIaP6E19oDRe1OAhMdaKcB5gRwJq
	qrxNZLWkctEdOeu4/FcHOv3X/qW+jbd4YelN097BlNlKZPSxkzDY/taoEpmuGVSk
	M1HmTQnaBr7pVVTBXfmrxAvePEGYXeQSPrMs5k/TAhbP7Gr4qaai3xr2QWjvx2g4
	pxHV9t0H9ZKfsfqkGMd+2QbQCI99Agc9AN4z2Hx0LdgBgSQyZvz+pK1xIEOp46ln
	J7FDSQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3jhf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 04:23:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso9759297a91.0
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 20:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796099014; x=1796703814; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=;
        b=P4MmHQJK4wz1lrdaNY0FCTHP7DyXOLJK8Ku8fEU8hnEjcjvDDOu3oVqNb9D9bX4V5F
         qaFRMI0RiAW7HAppla/14iVFJyzNMfVD0oP9YL9sDqcC7iZFYw56rA5xVWwFZb49I0iI
         JBGu5DMZfpcrdM05ruKVjVhIRl/Qgmkrvoc14x/SuxaLVft+zBYOfcz0vjmV77KSSeyY
         dCb3ln3nZJ2GNvMauCTfh/Nzpq1fyql/1VBHehlAgtpmifP4oh+nw5CTk7yMHA1R8Mc9
         9Dpl1dr7xrDB1/rf17LZ0mZGBTIx7KvWdOYMWUMqNTAJEot5Rmlh38Nn7jKX6q4vz5Kq
         6Xwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099014; x=1796703814;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=;
        b=FJWPRrkaEzD3MOYkHChik6MJy6GwTDdqfHqXP8zlCpv4HNtS5q/unmOW60j2C0JMj6
         Nm9eOADAkPOjr2uVflPQBJ48f7qAa9c3k4lnIuXwaL75/rIWHSTirdSGbLw6Qrd8OtoW
         C9G8gtxGFY/e+ORFCnR9aqvrJ4WW4euTWbSJ/0uO7KaXKAqAdUR0aS4wKpzFrqLNYn8q
         ZfGiHOsnhzVU2eTKLkqrYZJIdZFS70s7jyAadwi1b17GoQmWEUSp6rH1Si+j2JsmmGDL
         TefpqctKPrpVdvVQFnfx2Cm3fB8ULPk4Uyb3xqvcDDGOF+fDsk8BvnJks/P9+YD+gAuS
         t6bg==
X-Forwarded-Encrypted: i=1; AL+hErE9GuFaAkw6UemsxRoPuCGJf/aJg3CFlvXH7QpCcLaXY84DQipM2qkBoSmLpylJQ219HVQjNWwySFjygxAPNA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9xPRBmQ11u7xp5TjEIIZtnGk8sFNZusPIGWhAmDyBV0zzFhBJk
	ZsUCVT5BduNItgg1X3Ty5QG/vytBCGfyKS9psjfk9pI3g98SY1nAnLQ7kar1acESuDc99G7hwaf
	xO8VKjjtaqiDlzZLYB9TyYaAUCz3B9FG8FfN83TFPRSJVg/KLIRf0x0zOQEpmv8+2eRYzWDayl4
	4=
X-Gm-Gg: AZFdTZdZkC+NNeq9efb8jeiG6TdktdcnA2yU7AJPLagJFFOQtlAbvv+Eubg6NcJuYMd
	gfl4FqloiXpVoc/jIIGjmLwkM6uMZcsbGTAVSST+/2RnyfD4lsN8kDaegdQHdp5M9lH2ENKfvB4
	rCQdZsQ1K/q2sirlBI2ItlwEkqMC7QbOqKCKysPXr87sbk3ISc/rztmXYo6SoVP46vuJjFekzID
	Uq/qjumVQSPNxK4USIlf8kndQYbpfraRzCwHXnydlsKIGa/anxHM6/BNx65GiKZ2Krrbn+gkd8C
	5SCShBGlucm4FPKEQPjwPr+4KiDDKok70p/Chs6xQn7Ot45X5NsBMzxGEr5LeYGIQqum01f/VU3
	QgPxP2t9TuwGGWZMrWzRGIa/6EdK8VgSjbVQak2Jczi1MXtpnTUT8pu/8iQ7Ze9T1OoQjvMwmBM
	T0cVyBeEF5EYy6P685UaP9foOMHsvnoglTCx/+FOVK1Wb3
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr34207586a91.35.1796099013952;
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr34207543a91.35.1796099013462;
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:4166:bb69:f86a:b5e8? ([2403:6200:8872:d30d:4166:bb69:f86a:b5e8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b457a58d04sm24510906a91.0.2026.11.30.20.23.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
Message-ID: <4dca2612-b841-49d8-929e-1c76aa46ad15@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 05:23:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 2/2] dt-bindings: net: dsa: Flag unexpected
 ethernet ports
To: netdev-bot+sashiko@kernel.org
Cc: hauke@hauke-m.de, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
        woojung.huh@microchip.com, UNGLinuxDriver@microchip.com,
        jensemil.schulzostergaard@microchip.com, ansuelsmth@gmail.com,
        arinc.unal@arinc9.com, Landen.Chao@mediatek.com, dqfext@gmail.com,
        sean.wang@mediatek.com, daniel@makrotopia.org, marex@denx.de,
        john@phrozen.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261122160907.200727-4-krzysztof.kozlowski@oss.qualcomm.com>
 <179545031306.3135.11482802242328622537@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179545031306.3135.11482802242328622537@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: SB2znS1nZ6rI0KcP83JDPWY-eMvWC09u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxNyBTYWx0ZWRfXxLLU/YPTJTOd
 CWKQRd+saH1iH0cL0gJep9ywKM+xm0GVGw/w1vedIlHe2SOLradNX58pAk7Z0USzLhzwp8TvQhR
 Vy4vOMpRKf91t9Ar8+H13WTps3GD4BLkCxu6TLfWKrvnAtwgF+bqemKaaqfFVKQufldku29UHnL
 5AYJk0HaYzP7K86XFghBUaXdbmOc+t8tHBKfBVexVCPkq3ZCCj3dGZ+hfCgMcdmto6N5YcXhDdv
 +M+GgukDGA4sJEfdFJ9IcQ5lOEzUm5OEBXT+jj/34s3molV1zqxtLiLcX9xVwYN+j3ic0AdGV55
 Nwruy62/8/t4TGKr3XhmURJbOFrTkZ95o9Ko4D/brkQErhXUnJKvor1J8a5W/bCcxUYVZsUBUb/
 6xmWr/W3l/5vmSVFWVOO1ri+xx9AgHxJHGvW/9A7Pf/yoHYajPTU4nLN7oF8HdtrMtSB3wX7kvS
 /bd8RoAU4YZr1KvOOzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxNyBTYWx0ZWRfX/jAu/0tDxlx7
 Ydb0uzFmkVgV80QLolPFL24RMQqhNHGazlFKeHYCnF1zIvyk87REo/wle9IrrJCr9OZS1D+2drc
 DInCwiHGWNzmLz2hv871gUMhm92k6Ao=
X-Proofpoint-GUID: SB2znS1nZ6rI0KcP83JDPWY-eMvWC09u
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e4bc7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=yC-0_ovQAAAA:8 a=Pnk15Aihtki_9u04L6cA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_202336_264909_1F151297 
X-CRM114-Status: GOOD (  17.90  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/11/2026 17:11, netdev-bot+sashiko@kernel.org wrote:
>>  
>>          $ref: dsa-port.yaml#
>>  
>>          properties:
>> +          reg:
>> +            maximum: 6
> 
> [Severity: High]
> Was renesas,rzn1-a5psw.yaml left out of this conversion on purpose? It
> looks like it has the same problem the commit message describes. It
> references dsa.yaml ports, its ethernet-ports node uses
> additionalProperties: true, and its port pattern still limits the unit
> address:
> 
> Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml:

This is fixed by Lad's patch:
https://lore.kernel.org/all/20261120002549.1908299-7-prabhakar.mahadev-lad.rj@bp.renesas.com/

> 
> allOf:
>   - $ref: dsa.yaml#/$defs/ethernet-ports
> ...
>   ethernet-ports:
>     type: object
>     additionalProperties: true
>     patternProperties:
>       "^(ethernet-)?port@[0-4]$":
> 
> Under a renesas,rzn1-a5psw switch, a node such as port@5 or port@7 does
> not match this pattern. It does match the generic
> "^(ethernet-)?port@[0-9a-f]+$" pattern in dsa.yaml, so only the generic
> dsa-port.yaml checks apply and it passes validation. This hardware only
> has ports 0-4 (4 ports plus 1 CPU port).
> 
> Would the same change used here for qca8k.yaml work for that file too,
> i.e. "^(ethernet-)?port@" plus reg: maximum: 4?
> 
> nxp,netc-switch.yaml has a weaker form of the same gap:
> 
>   ethernet-ports:
>     type: object
>     patternProperties:
>       "^ethernet-port@[0-9a-f]$":
>         type: object
>         $ref: dsa-port.yaml#
> 
> A node named port@1 (no ethernet- prefix) or ethernet-port@10 does not
> match this pattern. Instead it matches the
> '^(ethernet-)?port@[0-9a-f]+$' pattern in ethernet-switch.yaml, which is
> reached through $ref: dsa.yaml# and only applies type: object.
> 
> Such a node skips the NETC port schema, including dsa-port.yaml and its
> unevaluatedProperties: false, and passes without a warning.
> 
> Should this patch cover nxp,netc-switch.yaml as well?

As Rob explained, that requires a bit more effort than this simple cleanup.


Best regards,
Krzysztof

