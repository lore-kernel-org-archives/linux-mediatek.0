Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448D8606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 08:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MC0OE8zL;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OqeBvJA5;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ibIVk+m8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v2CDtmBIlS3q8VGsyoz4N6ersf2lwmzAS31MDLH9NE4=; b=MC0OE8zLXoaVrkf4UJi/cBz6kj
	gzuGZniFrETxUX9qtQdRs/8TGn3d50z8T0anu/tQT6fgQavkPSFzt4VxZrnnjTuDEquiSe1ucnN3G
	inzf14tyDZkN6OGaw5i05S/yc90MjKQRGcpET05lIum9jokgfMzoR/MFRAgz/Z9n8mAkVVTkgsn3N
	qup5RH4XHo4tU5ye1janHyVabh9d5diSm6RraCjo8unHursVQ92HMmR/rSYEe6x8OH2GZxEFQo4YO
	v9VzruhAfIjl/vcfKIJ9dSX5rL9qsx/EIxBGDhm2XT88h5zrqJoh6dc0IF3PfGSZX+WaKRxh68Ut5
	GmVWYXrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNfM-00000009sBu-45VO;
	Tue, 15 Dec 2026 08:13:44 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNfG-00000009s8k-397j
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 08:13:42 +0000
X-UUID: 69de4ebef85f11f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=v2CDtmBIlS3q8VGsyoz4N6ersf2lwmzAS31MDLH9NE4=;
	b=OqeBvJA5QcRGmH0lFulXVymAPsVFQ60atsStlyFTIGg1+QrDQNtcJaLECEw/b2SzeE5qFeU67yUJJ4AGDZBK8VCanU28dNFuuUV6CpG1V8tcQ5fL7tDJraXA/InxEZu2spiR40pE8h4gScmYMM2ri8ZMysTO5c/Xb3VV6zNR3cE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ff1f36f1-c214-4b69-94c1-0bc129cc098f,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:d669f40f-4746-44ad-a60e-af20814316ad,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 69de4ebef85f11f1a170bf5142e12a73-20261215
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <jeff.hsu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2064329147; Tue, 15 Dec 2026 01:13:30 -0700
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 16:13:28 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 16:13:28 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vpITXdt7J2pSGe/aQPuLI4JFx8AjBxwyCr49XElLM/GVRcXKIXUxS29Ik5+2e+yBTgcSh8kG292ngv7kCrRlVt1RisN4264aprt7FMfnt+t0udYxH0nR5acYJSR22mB3fxBsx6PyEJib2hyhTpSFAmtli2M2U1DdJT1Y8mVkoIIyffcDjYJdjgCztSP7Kxy8Rtxe3S4AWkjlqLtMlCfUilxqJRp4GTNlhBykB1+IdBo57EzFyL3aySeK8Ahglwtr4kxPs3ks4Uysaq18bSdv42E6yH9uQSPnkdva7qrolBhLoRFbHIeJbc7ArWYBJTL27yHDGDZctNXfPMbT3pvy/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v2CDtmBIlS3q8VGsyoz4N6ersf2lwmzAS31MDLH9NE4=;
 b=RpM+vDF6M4uCZTA6IrBtL09wbhcTz7nxJosuDxQ4fqmJQ34FRNzkUEvH2ViO6NUuuApCNR5SgXdi7zQK3n+RMF0Gk93R20RzYCOYzAtfgdjhO3u3A1APrKFATIYF5Io/t21oqJhki/UD8JZDON0d1PYjS/Lo03OrY1DuryMD9z+LMvRrQL/aK5aeXOareuyWqwhv6NiJfvCW9G2DfX6idRxdq3dEUO+PTsUK+U5VWZu+oyM4bbu7E2CE87tPhvq0rNMMBqrPqsQrsk6UyMGM6b4QvOcyjsoCXVbbecR1KiyG0CI0od6rv7M9WbVWBVcBEIvgy+DHg9o3nasCWBSyVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v2CDtmBIlS3q8VGsyoz4N6ersf2lwmzAS31MDLH9NE4=;
 b=ibIVk+m8UFTGI4jcB+OBl/sZR2XovgYKm81kB91LJec48UM/x5i0VqeJ0sMm+Kln/qjjMOp0ZL6qfNfmw0xTJGCI4NDClG2mi947jdZmJC1AXRuMa3Py/ulmZWHRbm2ZrqY1fvg92IoZs/aLpQCwldkpx10Ldd+PxCDIeHHZMAk=
Received: from KL1PR03MB7850.apcprd03.prod.outlook.com (2603:1096:820:f0::12)
 by SG2PR03MB6585.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:13:25 +0000
Received: from KL1PR03MB7850.apcprd03.prod.outlook.com
 ([fe80::82cf:b39:95b4:2dc5]) by KL1PR03MB7850.apcprd03.prod.outlook.com
 ([fe80::82cf:b39:95b4:2dc5%7]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:13:25 +0000
From: =?utf-8?B?SmVmZiBIc3UgKOioseaWh+iAgCk=?= <Jeff.Hsu@mediatek.com>
To: =?utf-8?B?SkIgVHNhaSAo6JSh5b+X5b2sKQ==?= <Jb.Tsai@mediatek.com>,
	"nbd@nbd.name" <nbd@nbd.name>, "lorenzo@kernel.org" <lorenzo@kernel.org>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
	Sean Wang <Sean.Wang@mediatek.com>
Subject: Re: [PATCH RESEND] wifi: mt76: mt7921: Add flag to control if need
 DMA re-init
Thread-Topic: [PATCH RESEND] wifi: mt76: mt7921: Add flag to control if need
 DMA re-init
Thread-Index: AQHdgfnTwqKDjKypGUKF4FAaetpHBbdMuGcAgBEb9AA=
Date: Tue, 15 Dec 2026 08:13:25 +0000
Message-ID: <8cce8ef26844d4d94cc88651046b01d949031770.camel@mediatek.com>
References: <20261202010935.1057906-1-jb.tsai@mediatek.com>
	 <b143d7b6-dfad-45f3-806f-c7312956e09c@nbd.name>
In-Reply-To: <b143d7b6-dfad-45f3-806f-c7312956e09c@nbd.name>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: KL1PR03MB7850:EE_|SG2PR03MB6585:EE_
x-ms-publictraffictype: Email
client-request-id: 5170bffe-6cef-4858-a498-9949870d1203
request-id: b605ecb9-a799-4533-756f-08df5a834b17
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: u7NO6IU5yLkAEtfALxmFrS4A6QF/h6J/KVTpAH3SIZ/148wF7Zhh+YHYTt3vsy1C8nq3JFQofeeTtP9K2ZalBAfrE7WTRS9s3gyc0Qv5eEz19vyq8w8n4cDFfDOIKtdmmlTcF+d1wOMayw0hSbLwyXobwLv6/pCrhGB4pUZErSrpK9JUykcD/dbIpBKSGDpy6vGgZ51rfh2WJyj+zPwrCy24RN0ze1SiRZwCh1FIxv2pTcN88QYIDpM7s2az/sZ2cCjHMK5vOat+c4S2u2j0gBXXsvk9ZZHgPGV3BQueskSMd+4kk8rzcOSM0YEEEn8bPPJ592Irgt9CcFEbt5zGKJk9fPD7/ZakU/OYEkWhpm6kEgIyMSuRdCi7AV5CVvDjy8EnK5N5GtJV8ZskHvUNssay7RD5ew9j3i75Is9IgrPQNobOU0Bqr38AuR4qMS8Nc4rgAjUCjHx7/g00Sfjwbp44Fg6v1lTdbvMkBFCISIRmxPtD/mhl9hzlrfozM4LqE4cqEDWdYw/Ed69ANDZZ1Gay4JbkPWdZWjIE0GqTbLHFqyAMevo332Pt+z0YygajF8fQv2qm4VH5v2/Lpoh4ch6NbT+fFEIibYEjORGDAhsiN1npKJNZYsb7+bgHWYrEf47gAtLcm5nZwfv4TkVqOHmCQjSLCH5E6qMAzcRKs+0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?c1JmbFp2d1NpR2dkRy82OG1NMEJoUXNRRzZVcHlnbHlETGtrYjFiaGpZL2x0?=
 =?utf-8?B?ejZPREIyOEhLUDhsOCs5NUhjOXRwb3FjNnpMYVZVZ1crTVM1ZVhNeVUwK3Ix?=
 =?utf-8?B?bmcyN3o4MHlXQmFiNjl1YkwwbnN6VFhuSWc5OFZnQ1FzSEhxajgxSS9raVlC?=
 =?utf-8?B?NnJoVmRCeDczNWVIbEt5S3FFUFcrSXpKZDhlcXdRcmdZcWl1cmlsbnNDSFZJ?=
 =?utf-8?B?NTFMNTVaUm14SFVvL3dyWnY0VStnUjg0UFA2cWFpQUt4d1I4QU54MTNJMzJQ?=
 =?utf-8?B?eGlwZ0tYUzhleUNsT0pSTEM5dHdmSW5FRk4zbmZOcStRLzhvaUg5Y202anpi?=
 =?utf-8?B?SkpXY2orYzY2Z21aNVVnM2sxbDYwMk5Nd2VrWG9LT29HZlI2TGhhMWQrZEQx?=
 =?utf-8?B?OUJFM2M3NFFYRndacCs3Zk5Ba05MZ3E2cEozMW1KWWtEYXZIbS9UenhKT2NK?=
 =?utf-8?B?TGNSeGJMYkZiTkNhT3E2WExYQmZPNU1OTEJoREtSQS9MK0ZEMnZHTWswRUx5?=
 =?utf-8?B?SXVlNXdtYW1XVXVLQnZTOUFMSXFmNUZnQ2Zhc0c1cGhkaEd1YnZJdkJrQURZ?=
 =?utf-8?B?UFUvSFBSMnhTOXlGU0ptYTVVOXhjam50M3pMSTBrSEszVVRpVkhiU2dIUlFE?=
 =?utf-8?B?bGIzRzg0T2ZtRGxRNW9PcnYzZmV1V09vRDhES1l6MVNQKzFTS3FQL3BlN2Jv?=
 =?utf-8?B?K2FzUUtlVGduWUlVOHVDeTFJNnVTZzR0S0VuOE1GN1lEUEgrODVQcnpyKys1?=
 =?utf-8?B?dTlwTjBJMytzSmpFUEhYdUtSbitFOVYzbEtSM3dac0F6UWJKaTY2bGV1Z0RR?=
 =?utf-8?B?Mjg0cm10ODRjanNiOHVXQlNGaU91elpsUnc3aTZoOXdtcDFVbHBYS2NQRkRC?=
 =?utf-8?B?ajNzb2tVQWJnYXpNdmMza1RtdE9yQ0pXbm1Oc09HNFRlR1lKUDI0QUxwMGg2?=
 =?utf-8?B?eVZQQ1N6WXpuSVB5bWxtaG9USURBRHhRbWZ0Wjk3ZjVwRXRvQ01qZVVsUVdG?=
 =?utf-8?B?QXFCYUswSHFJM0FLMXVrcGhndDRoa2p0bklyUWdSaVFDcy82Z0FkazZBKzZo?=
 =?utf-8?B?SVFhQnpKRHNBeXRsUEtQTHJwby9CejZhTHl5cE15Z3BGT3dxM0JTaUEzbThx?=
 =?utf-8?B?eFo4dHliUW9ycUppYWs4ZEE0SGQveSt0U3dRdkdaWEVRTGFLZWlxTGVyVGEw?=
 =?utf-8?B?czFZZXBuYnJiSDkxM1JHQzdPMk5GMFNSZ1l0UFFBVy9DYWpyajVVeGRseW5Y?=
 =?utf-8?B?b0VYdERrQXh5VDFUbmk1bkh3UmVQUng1QnR4d3ZnM2NrT2VhalZvMG9ad1pq?=
 =?utf-8?B?eHl3MVcxaDNTREZObU5XcGIyMCttSVZiQ2RrQ1JEeUZQVkV0aHpJVjRGMmho?=
 =?utf-8?B?cGx0YWxGL29XZGY5VjZkSzZKZVh3bmh0RDRSUkRQZ0xsUVI0MXY2T2lRQzlo?=
 =?utf-8?B?aDBzVkt4RHBjajRwS2F5N0tMbzVwcUlXTUhSb3RQdCs1MHB0Nk9NMTgzbGlI?=
 =?utf-8?B?czlxc1RmMVhSWlRDQzFUSmVsSVh2eGxQN0QyVldNK0NQTTdVdUxoTlNZckYx?=
 =?utf-8?B?a093VVU1M0NrMjRrblg2ZjNqUDNHM3ZTNGpoY3dpS25RSW12K0FmbWdYbjB5?=
 =?utf-8?B?N1lBSjZhejExSHl3MnVQdzRFSDBPNTN1aEZhK2NtMVY3Sy9JeGN4WmpUalFI?=
 =?utf-8?B?V3Fzc2tzUWRUY2F2cmhBNForemlmb1lraWJLRVdLdEh0d3lrUS8yVG0xdlVn?=
 =?utf-8?B?ZVFtY1R0TERoc3RkUjBlS1UyT0Rzam9nL2lyNmdJWXUraWxYSmY0SmV0OFhI?=
 =?utf-8?B?U2JJTHdhRVpiQ2hsRUx6MjdHWmxtOVRoZ0l4ZWgra2RTZWsxWHBTRmFnek5u?=
 =?utf-8?B?eDZuNmUxWFh1NnA0ZXduSFd1QURhVVBoL1ZDSFp3U1Z2RGI4TnBSZmd3NlpW?=
 =?utf-8?B?K1EzVnVNZUtPRzMwVEpFQkNiT1YyeHU1MHNIeVFKNFNQc2d5YVJEejRPUG5M?=
 =?utf-8?B?ckhtdUFkWWtzeXJsNm5JNUJ5akNGcE1raEN4UDhMMGRtTEg0S2N4M1BwNit0?=
 =?utf-8?B?d3NzMG9hYW16SEp4cjlveXZ3TW0wZllNbGRFMG8zb2Y0cUNuWUZTZE9YZ0VY?=
 =?utf-8?B?VXArbitrUVRXUmRxQXZ2UE5oNTJwR3N6MGRST0hGNkdKakY3RUJ1R2RaS2s2?=
 =?utf-8?B?RWtiUDJTaHZSYWJVSlNkSXBYYmRxYmkxSVlWN1Zudm1xNzBZTHNCaXRkRzhB?=
 =?utf-8?B?NHVzL3ZoSEVieVB1b3IwbFQ0NkxtZ2IwNWJJSlBNQXFwS2FQeXZmSENZUWdE?=
 =?utf-8?B?bjdJNmVGWVN4QzBVM2JOb3JIRG41MnJWa21uRmMxY0o0TlBxQWM3Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <67F608ECC842BB448F84490D5DDE7B3F@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DnE6A97JWjv+A3YnYwGraigD20fe4c/LUz7VmHzU8M18pyKKAFgq+49gkrbcgktcofRr//6oqiV++7BkfE9SGDsjbyyYKWbNNl59LRRNH3lhP3JeIx2QKmX6MuGlVH29MTxHmXla6rjoCrxMCY5BQoQ2c3yyZMkdmclETtUhSznIG/O6yuaabk0RoKRlsMPqmrjqHxEfXy4Blhs99CCqGQgLMyPOPXSoQxrW3dJckKnZ6z1RjHHg1roW4ad5X5fTFQNmrEvdLP2RXsmzxP0PGnSzLIoUC0cCR7v6YK3/71NZptEFhS4Q7FmT4xFqtC9488slkAdsrY03FdlfCVkWDA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7850.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b605ecb9-a799-4533-756f-08df5a834b17
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:13:25.6662
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ok24STPQW3rIOFcthLv4jxpCpEV608hH9Lsyd4Pdc2gEWNXKf679rXB3AwkyEGfxC1FHAP6/AUwBC4XbEVJPJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR03MB6585
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_001338_807236_E331CF03 
X-CRM114-Status: GOOD (  11.49  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDExOjU2ICswMTAwLCBGZWxpeCBGaWV0a2F1IHdyb3RlOg0K
PiBPbiAwMi4xMi4yNiAwMjowOSwgSkIgVHNhaSB3cm90ZToNCj4gPiBGcm9tOiBKZWZmIEhzdSA8
SmVmZi5Ic3VAbWVkaWF0ZWsuY29tPg0KPiA+IA0KPiA+IEFkZCBmbGFnKHNraXBfd3BkbWFfcmVp
bml0KSB0byBjb250cm9sIGlmIG5lZWQgZG8gRE1BIHJlLWluaXQNCj4gPiBtdDc5MjUgYWxyZWF5
IHVwc3RyZWFtIHNvIG10NzkyMSBhbHNvIG5lZWQgdGhhdCBmbGFnDQo+ID4gdG8gY29udHJvbCBp
dA0KPiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IEplZmYgSHN1IDxKZWZmLkhzdUBtZWRpYXRlay5j
b20+DQo+IFdoeSBpcyB0aGlzIHBhdGNoIG5lZWRlZD8gRG9lc24ndCB0aGUgZmllbGQgZGVmYXVs
dCB0byBmYWxzZSBhbHJlYWR5Pw0KPiANCj4gLSBGZWxpeA0KDQpIaSBGZWxpeCwNCkJlY2F1c2Ug
d2UgZGlkbid0IGFzc2lnbiBhbiBpbml0aWFsIHZhbHVlIHRvIHRoaXMgZmllbGQsIGl0cyB2YWx1
ZQ0KZGVmYXVsdHMgdG8gd2hhdGV2ZXIgaXMgc3RvcmVkIGluIHBsYXRmb3JtIG1lbW9yeS4NCg0K
VG8gYXZvaWQgcG90ZW50aWFsIHBsYXRmb3JtLXJlbGF0ZWQgaXNzdWUsIHdlIHNob3VsZCBleHBs
aWNpdGx5IHNldCBpdA0KdG8gdGhlIGNvcnJlY3QgdmFsdWUuDQoNClRoYW5rcyENCkplZmYNCg==

