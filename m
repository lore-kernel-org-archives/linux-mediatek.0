Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0230606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 06:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UARyAemn;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=JdpJxm5k;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=mgMJlkhE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gLr7J21QfBgDfJIy0X38FYhdqJtKFpmuQC4P+ORPoWc=; b=UARyAemnrlzQV0lXKZpnBSuE+P
	s7pwi/jgFvJV++YuDkv+gzDqNddv9Q4e7JXcSt5gK5MTWa9yEmeSsL8jtY2QlKo2x1R4poBkYASXl
	sNO0m91KyP0QKz6WZN40zzyLSaxzv44gRQzxoBMo1hcLoKY9UhdpMLohHj1LLDMgvcR4IP3qHowRm
	7Nlm9+9F18/+j33p9lQe80ZlfXn4qQW4w8QC4wcshQYdqcwfmn15cXN98Ku/4hqMvbB7AJGIkTKd2
	L10ijDM8Il4utAUpPCngHLCuvdxcOXunfN5vKWbVxvmtlkyFaGx2bJeYfu4lc98pWva5z/3DIioWI
	7AsQsIRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLrn-00000009i3c-2MSu;
	Tue, 15 Dec 2026 06:18:27 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLrl-00000009i2u-2DCp;
	Tue, 15 Dec 2026 06:18:26 +0000
X-UUID: 51fe863ef84f11f1a170bf5142e12a73-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=gLr7J21QfBgDfJIy0X38FYhdqJtKFpmuQC4P+ORPoWc=;
	b=JdpJxm5kYKVCNjdG1jwDxEpZ/b49Ls8GPtKVzCkxLANSWMF8DlE1+OxRT8pjlkX/ilCXRQQ75twTPLTTaYKOtoDRvHO3uUolRt+IHRNyZfS3iloXQTQtoU2Y5SMPBXVMh141K9FevaYsMkgWZ5/I9hRFX8uBd31wXIbg5+BWhtw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d111cb1a-464b-432d-9c23-124f914b734a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:648e5895-eedd-4f4d-b128-fe947648c8c6,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 51fe863ef84f11f1a170bf5142e12a73-20261214
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1444287283; Mon, 14 Dec 2026 23:18:18 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 14:18:16 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 14:18:16 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CtnIHgTsKnAMdz0m83/NoaL/jKJrprbEW9QApGPaRF2trb+ceaQtzy3XpkBIaWIU20aJ2yrKZeoZy/W+Fgqr38cQtlw0qXup7fg3OOgxdxMNdPly6w1acAt8O6RUmFu4CfOKqf38YugNzOWpOd8lecOqj6rrhhrC098zslPNDqvQZG+GBFgNFQSCdTSzud9DA7cdrWvwgBCbUxPtd1nvxeXyk/SO0a6IF3jd+EQR1QkuQOsga7ANiCKLfhfdTH/uk6ooGm1Q97w6va/XptFLaVJrWRitHXHNkxkl0UzBDjieTzMeHOWSiQIzjVX2pN3+QW8NI0ola2QYB1iNvBVFRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gLr7J21QfBgDfJIy0X38FYhdqJtKFpmuQC4P+ORPoWc=;
 b=wwmf4SOO+b+tegOUhw7alvvvQbDKcA1RvulN+tECtUn4nD3Fm2wu83bMexDv/XOk+HXmsK+mP2lXuD4z0wmHSBfZglv+LWFqJJcZ/9fOWgnFlOXD+2rTGbYXDC+FQX+XVoS0RixyL6uME7/65AvyNgwcvcpxznMoz1Wr1LW5hEUOn3w7/KogsE+a5QBocCSEnG9DtHOpSjdJdYDLEbcMugRl/Eyfz+JWtibfKhWeF9KUhi1kvClYHPs2B1/pRzQ9w6bz8+k7+YGW+lwrIStqXo006nBvgrhm5tZu3M7suMCQfQTseIz/qnjji0r8pJHQkFxqFMI0rAnlr3rbXWi0xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gLr7J21QfBgDfJIy0X38FYhdqJtKFpmuQC4P+ORPoWc=;
 b=mgMJlkhEc1wCPbwJdW2GSkFXdyR8PnEUZGq/fUY8HuxIGLTsSxpfVlnVRuismPj/voEmCzqD0da1s0CTMtve8ji+WfROLdDit9JtpmJsE7kiCbH8H9iaok3FbHLb1MEn6XJBJh22vkEcOk8quhdJe7rQLSA4Q+RvWeuSpbVwtE8=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TYSPR03MB7572.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:18:11 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 06:18:11 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"westeri@kernel.org" <westeri@kernel.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "AngeloGioacchino
 Del Regno" <angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 10/14] thunderbolt: Make nhi->ops optional
Thread-Topic: [PATCH v4 10/14] thunderbolt: Make nhi->ops optional
Thread-Index: AQHdhJNoxmxMGzugZUy7RbzPtg38uLdWOKWAgAd2GgA=
Date: Tue, 15 Dec 2026 06:18:11 +0000
Message-ID: <e95559a6c4913c74f5435b999eb0d0352427cec7.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
	 <411644b6-e085-4daa-8b2b-e8c8bf40bcaf@oss.qualcomm.com>
In-Reply-To: <411644b6-e085-4daa-8b2b-e8c8bf40bcaf@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TYSPR03MB7572:EE_
x-ms-publictraffictype: Email
client-request-id: a3ab48ca-e8e6-4f3d-9d85-536bb4826bed
request-id: cad400ac-3046-4bf0-3624-08df5a73320a
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|56012099006|11063799006|4143699003|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: nJ/Mgyer645JUIZEHy3VyIyoNGV/xlqBNH8HyqHm/OStQlNhF9G5bs+gFMIkmbnmAaRiLh7Rol2PjEpKfG+AUJlYZFNKi9PBSLIoRc0CJgfVTllqcNzBPDtAZ/W8NvsZgaLavPrHgA4a99Efy3FpYHMiIBwSOK/IrKEN2Xdgt2MvgG4x3M0tJoGcOlPorPs9OtPBQigyR0PJCryFT+Zt6ojiM8I4UJV5ScKM/tB2N0VMScx7wJyppLdBRNZElrwJTEtLD6+1UokavezYyVgV5zC425qi3ce0M5/I3qHS7BMzvp8uuzJQ2W6Jh7bxl08hQu7/qt87n6nKfD1kpQvuTUnM9f+9RT0mtjKB2rEeeh+HHPMGoTezQQJl2wIDUArlvRUOZb2oZRF6bZs8CoyNonb3WlRuiEkCmZ1XqoDmmaMp6ZlsWp8nQB/RrAO2wKZwuc4iZjCUHkTof/IJbs0Ddtctn2ffbZAXjlv4IriSITJjemXmjoxImoYPO642MLsd93biiHSn/boe2A3Mzs/ZAlNGo6stC/cc3h1c452kwpqYrOtX0lKtyRyauDB5tDSLZte/X7837xti+kTeKrPJqHaqLX8Bx4orr0X5n36Pm2nAFs39khBot5uO43Nj/s8FVtIqTQy2725W5vkan33wUjSXDB7V2jp6Ebu4EgkyQDg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QkNKNWFaV1RCN05xaEM1VmdXb2JlVzUySmdPb0pBK2hCaC9wclVyUGFmaERG?=
 =?utf-8?B?TnoxNFBCNzZVTE9wNGF0VkFndnFNTkExejlMejJOclUvMnVnVVdXUWYrOGl5?=
 =?utf-8?B?a2ZRT3IyNFJnRmRVYlN4Wi9LREh6c2lEU0ZCa2k1c1NJWDRXZjkwZ0NxM0JZ?=
 =?utf-8?B?bnMwRWdJV1Bsb2Z3b2p5YUJKbFVpbldDN29VTlVaMy9FcHpMU2pBTzNIa3Mw?=
 =?utf-8?B?c3ZnVlNVckE0VVkrVXVzVGlBcm9tN2NVSnh4T3V3S3drSEE4eklQaHdkdW5k?=
 =?utf-8?B?QlJsa2RiSWJNWExEZ0V4MnNybGpZejYyZW03T3JPaWxTTU96VzN5ekNOSVMx?=
 =?utf-8?B?a1QzdjBzV0RhZEdpZi9FNkdXeHV5V2V4bURuVnJTMlFac0Y3RDA0K0hqRVhC?=
 =?utf-8?B?d0JndmZENVlyRnpMbkhUR1N5aWFGaC8zQjVxNHVCTnJKb1dUVldIL0djelBl?=
 =?utf-8?B?cG9JVzZaQ3BjT205V09aelNLV3NwUndOWlprZXkwaEdtd3c4c0dVTWhoaTdw?=
 =?utf-8?B?SFhzUzdVNzE0WlB5QU9UT28rZHRKVzBaa2tSeUwxVFlXMU1OdDROM0liY1BE?=
 =?utf-8?B?enRPWWpySTd2MVA3bkkxSm9QbGZmdjVaZTV4T3R0WmNPYjBEZFdZYVVFU2lr?=
 =?utf-8?B?NlFLUXBPQkdydUlTNnJlN2lqQW5Fd1owUDRwWmI1RnBGcVRwQjRjcjNpNXM5?=
 =?utf-8?B?Y1ZxQ0lmTlFPek9EcW4rRlpFNUlMc25UWFZsM2RWaGJ6Q3V1b1N5Y2tRRS9O?=
 =?utf-8?B?R1E3R0hyQ010TEU3NDFwdUROUWVQNVo1MVYrLytPN01XNkFBQzdvT3RHQUMr?=
 =?utf-8?B?dVhiS0ZiZTFrSXhSRStPd3VQVS84QkVKekZxb2ZvNnRoSG9DMVRicllXSytD?=
 =?utf-8?B?V3JKdHV6TlRiNHNMOTZwcXFxa1ZpS0p0QWhLRmxhTjlKYTFmSVZTNWRmK3o0?=
 =?utf-8?B?ZCt4L0hENVF3bCsrblNKbXRtVnhSenlYU0lwaVZQODlSWkRtMlR1dHR1L0V5?=
 =?utf-8?B?bWN5K3lKdWxpWFp4YXpFejh2OHo1RHpmOEJIMHljM2pSVG15MWxDVzFnc3FV?=
 =?utf-8?B?Lzk5VHdaZGhYTm94Z1ZxVTdWd2JycExnWTVSOXlvSTNldU9yNlhNZkExVGFk?=
 =?utf-8?B?cXNsU1BaRGV2OXlvdUlBQkFWUVlnc3hETFFLeUhLMmhuU2Q3VzF5VUMzM1Yz?=
 =?utf-8?B?MmhVZlJ1TXFFd0lHUytTSXZyZlBGbW1QazI3bnZ3U1ZVTFVnSGhRK2dMcGJX?=
 =?utf-8?B?TUtsVVRadGpaVUltK055WHZ0MDBFREVSSCsvMTJzcVJ2SkpqdlV5S3BrTkxW?=
 =?utf-8?B?VCs3L0hEellqcG1qbUY2bVpZb2g5V0s0SHhyaEZxR1RQeTNuMkphQ3ZnUm1X?=
 =?utf-8?B?TzBYbnpjTjY2SnRSWThVcmozZUZsYmNxRnQxWnNkVldOLzNnZGZ0Ukc0eUpa?=
 =?utf-8?B?S0NIM0kvdmlBUXRZZmZrOVpqaHM1N2l4UE1zU0NDWjlKREJ4V1BrMWdqVkla?=
 =?utf-8?B?aWpVR3dHcVNqL0FSbWxQZzJ2ZVgvbjB2TUE4d3lZSDkyczVUM3RXSkt6ZUg0?=
 =?utf-8?B?dm5vdEtpbGZrK1d4anJPQkwvU1ZManBXa2U4RWZ5RktETDBBRkdHMkF4UkZy?=
 =?utf-8?B?Vk1rOXA4MUFob3JYa2NIcENZdCtFdVdzekZWdG1ZaCtTZHc4MGllZ3AzSTZE?=
 =?utf-8?B?SnBIQkFDQTA0czUvNEM2Uk92OHhFeG4wQ0gwbDloK0J3L1NFNWY4Z1ZuZExi?=
 =?utf-8?B?eDJYOWkwbmN4WDUwR3drdUhkUzhDdllEUDg5dEN5YlhrMDJ0TmhxakZWaFdR?=
 =?utf-8?B?aXNzbitROGJvNUFIakR5Y2pMUDJFZzF6Vys0dHRhbjJaM05QTlhpV1B6Nmpk?=
 =?utf-8?B?VkljOFYrdVpNZTgzNjRxeTZuUEFBeXY1alVSRWVYNEYyQk9LelE5OVZySjM1?=
 =?utf-8?B?eHFEL3pqSjQxaUxVQUY0ZThlZTFXdWJCNWNia3JQQmZPVDZhN1lWWWpZQUhF?=
 =?utf-8?B?SnU2V2ZZQmxLRGFKWFpVREVpVlBoMFVmWkljOHI2V1FqcjlHWjFJcFVHeDhX?=
 =?utf-8?B?d0Z3a1RCV0JVY3Q0S1A1bnpBdDV3bmkyZURXbFNwSVcxdWdTK3J2TTNlQ25l?=
 =?utf-8?B?QlFpVlBQLzNWWitqd1B1eWdPNVBjY3ZFdUJFczFTNlpYVGRhQVRnTzdkS2Z2?=
 =?utf-8?B?RmZ3YlREbkd1bFFwbG5lcUs1VmZ4T1JLQVJIQ3lLL0NwRWZPUks4c1V5bG1E?=
 =?utf-8?B?NVVwWDFOYUlqblFQMjhNblM3WjQzYU02cFBQR25ySjEzeEFob3lmZGFycFVM?=
 =?utf-8?B?V3BqOUlFQXhGUDkrOWNtVFFuK3JhRy9NeVRha2hmaUFDZXBEOXhBZG1nb200?=
 =?utf-8?Q?qYiSZ2435fjllPOg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B418C08824E6BF408F9CC780BB9F988F@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: E+nm4xFYICWx2NJgfBM8fnWliL3ga1fA6g+XxrI+0AocvrAfzeV+0yMRZSxLqoXlLKpxAXczAsyGJX4SGFD/sLAtpQq3SC0qzyKdrhUbJY/NuUcgYi55eF3CHmPYnsdixfP6n25c8oEuRJKZ7x5dj6SVjdDOC29zIJ/IgAFG00ZmsbswSgxX/jLQk6YjpG/6e3QAWJffO5P0WRGMqjf6iMSeKdAxFRzmOaZbtjvQIEEUbhY1hcDlah1MFYX6qyGgU69BwxInjv45+DF6J67q+8Wfc4qce84xUtbk1yLq+TTAmAOzIZxlGKR2Ym7DHTgmxdy7tLuYMiNywvG9ZrYd7w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cad400ac-3046-4bf0-3624-08df5a73320a
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 06:18:11.6563
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 50wGe1E0xX++xvP5Lq4zFQq9+g6fWPJ2GT+6gQ2ABplhpKN/WkRE66RvJ5nORJ/KpxpNV1ihwjqu5qNQJyLJ+mAUU+HDECcm87hlyWLjvzE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR03MB7572
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_221825_582196_86ED9B03 
X-CRM114-Status: GOOD (  11.88  )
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

T24g5ZubLCAyMDI2LTEyLTEwIGF0IDEzOjIwICswMTAwLCBLb25yYWQgRHliY2lvIHdyb3RlOg0K
PiANCj4gRXh0ZXJuYWwgZW1haWwgOiBQbGVhc2UgZG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4g
YXR0YWNobWVudHMgdW50aWwNCj4geW91IGhhdmUgdmVyaWZpZWQgdGhlIHNlbmRlciBvciB0aGUg
Y29udGVudC4NCj4gDQo+IA0KPiBPbiAxMi81LzI2IDk6MzMgQU0sIENodW5mZW5nIFl1biB3cm90
ZToNCj4gPiBDb21taXQgZGQ2MGZiNDg3ZTU1ICgidGh1bmRlcmJvbHQ6IFJlcXVpcmUgbmhpLT5v
cHMgYmUgdmFsaWQiKQ0KPiA+IHByZXZpb3VzbHkgYWRkZWQgYSBtYW5kYXRvcnkgc2FuaXR5LWNo
ZWNrIGluIHRiX25oaV9wcm9iZSgpIGJlY2F1c2UNCj4gPiBvcHMtPmluaXRfaW50ZXJydXB0cygp
IHdhcyByZXF1aXJlZCBmb3IgYWxsIGRyaXZlcnMuDQo+ID4gDQo+ID4gTm93IHRoYXQgbm9uLU1T
SS1YIGludGVycnVwdCBoYW5kbGluZyBoYXMgYmVlbiBpbnRlcm5hbGl6ZWQgaW50bw0KPiA+IHRo
ZSBOSEkgY29yZSwgc2ltcGxlIHBsYXRmb3JtIE5ISSBkcml2ZXJzIHRoYXQgdXNlIG5hdGl2ZSBz
b2Z0d2FyZQ0KPiA+IENvbm5lY3Rpb24gTWFuYWdlciBtYXkgbm90IG5lZWQgdG8gc3VwcGx5IGFu
eSBjdXN0b20gY2FsbGJhY2tzLA0KPiA+IGxlYXZpbmcgbmhpLT5vcHMgYXMgTlVMTC4gU28gbWFr
ZSBzdHJ1Y3QgdGJfbmhpX29wcyBvcHRpb25hbCBhZ2Fpbi4NCj4gPiANCj4gPiBTaWduZWQtb2Zm
LWJ5OiBDaHVuZmVuZyBZdW4gPGNodW5mZW5nLnl1bkBtZWRpYXRlay5jb20+DQo+ID4gLS0tDQo+
IA0KPiBSZXZpZXdlZC1ieTogS29ucmFkIER5YmNpbyA8a29ucmFkLmR5YmNpb0Bvc3MucXVhbGNv
bW0uY29tPg0KDQpUaGFuayB5b3UNCj4gDQo+IEtvbnJhZA0KDQo=

