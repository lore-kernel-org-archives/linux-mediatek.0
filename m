Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2231606A32F
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 08:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M53mbX23;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=aDm51ufW;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=VhvStqYC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EOIx2PajO2et5n0WzQXlLORpUt6/LBgh5vAvbhXiag0=; b=M53mbX23tqdfjdM5Nr0Y7zSPJN
	NIXx7Ed2lwQD3PoE4JvY7lAh0r4Qmx8BFFIVfCfwmNapIcIhHM3Ub3bEBc7+pbDjDgvITaX15hVhe
	AxKs+WnNqhur5P1oeFI1R8e4zHi9Mw5YgnNRmqC1BanMUqgBe+1Wf9zyZMlGZPmuDWFst4MTp+pCf
	rl1FiZnFRsRz1h1E3xEeiF3Nd/5ANeM0KPC8bqeDuoWM6HU0uQECJEnhGB8+ZG9bMTMh3C87X0oyN
	FElrb3ECI3PSUq41Ar/yCC5qxLJkdcAg9G6k7WqMgG25UzwoAyya8Hx6C66mF2bVOk+836Tz7xz4f
	4bYynxbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCmh-0000000BBdV-1xnO;
	Wed, 09 Dec 2026 08:12:19 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCmS-0000000BBbt-0ezZ;
	Wed, 09 Dec 2026 08:12:18 +0000
X-UUID: 343bf6aaf3a811f1a170bf5142e12a73-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=EOIx2PajO2et5n0WzQXlLORpUt6/LBgh5vAvbhXiag0=;
	b=aDm51ufW0V6EixE0L9h6xySy7KqWBxkNQezraKo9evpZJ1fmg/y17eJAgxqHT1ziasI9Q5/VD9zlvlfoLWODqvQ98KFT2iqUj8LeJpx+5x3EVkU/ijf1/LrH43jc809QpbvVAOXztWIK6HwjvE/0miI3BT5K7p5ifTN0LCiSiqo=;
X-CID-CACHE: Type:Local,Time:202612090040-07,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:7fd5a5bf-7f88-44fa-8778-20ba3697424a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:da91a5ba-7a7f-4c21-ab86-975034bc08e4,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 343bf6aaf3a811f1a170bf5142e12a73-20261209
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1761661996; Wed, 09 Dec 2026 01:11:58 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 16:11:55 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 16:11:55 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nOonK/m/tCh+wq7dnb27ZqZVEAmqFnFBeg14+9JAulMB8G1KTQTXb10zjie+rZ7HdWNt3kUYs+NWxlPXBJbWE4kaCAeb/dtjPc0F0AKN/5rP7wUC5SAdWnJtpqS/FZvKe/wNOwH8ecTu5zVzIT2gGYgvTeqOSZ76WOY/tHm8lX/B2F51+8IgMuC9jbX03I88h6XEQ9dnKl2fGIP+K9KeE5qPxqlnBVrsLQgyv3q0W9dz1EjqQfUpPFjK9Ng69KX8Kcd3jV1NvgKnKznsUaEJ17uQIml+0G7VpKGvFBF1Mi0rbJKcOcswsbetBy2PkdXVyR2A8HKfV76JpR1/faKGyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EOIx2PajO2et5n0WzQXlLORpUt6/LBgh5vAvbhXiag0=;
 b=U67tJOLS8yAmpTl0YuB5ecPP31VtWrVsw6p/qMb0X9HY2Ko61R5r+cYPq773R/zAY0i5yBkuIksx4VDLi5L0OcVEMZdiJatQfsQaBxx2+VG2VANc8GbtJLdtKYISxcNx+7jDrPSM+l8c4+5Ai61iTncuVaSFPpdTj2peBNLyNDj80kh5kAbQbwfd7RMI2IB7JLSO1VXalDJGZI89t/rhmmFXbB/LVzHzAqxeaGFOuBs/dBf0/BgAKQmseY225AEs1nRB9RNscQDHfKip6k0IviCJeH4Lm57eI+h+6Wv01UV9uegI6CySJrBYtoKTrfJPhpph840SOHsDQwX1cd9qww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EOIx2PajO2et5n0WzQXlLORpUt6/LBgh5vAvbhXiag0=;
 b=VhvStqYCeanf/8XneNZbLR1Go8CIOSz+5Qmkl5GkvhzIrnIxi0A9G1EcmeNEZhcTfYIaAyR83im96uTuKMpCJwGcBI9mUnrzC5IhIY6ZX2wSCB1S1Wz8g1DoG1X7RkkqPJgjPtaEukU3UZOCN99+AGVFqqh0LSFHGWFU//hlDEU=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by KUYPR03MB10215.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 08:11:53 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:11:52 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "westeri@kernel.org"
	<westeri@kernel.org>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Topic: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Index: AQHdhJNlLIqgd+g4T0yM/bJaKFvbIbdUPO2AgAAjJoA=
Date: Wed, 9 Dec 2026 08:11:52 +0000
Message-ID: <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
	 <20261209060341.GA210128@black.igk.intel.com>
In-Reply-To: <20261209060341.GA210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|KUYPR03MB10215:EE_
x-ms-publictraffictype: Email
client-request-id: 44de5469-ae94-4c23-8596-41bb1d5ee732
request-id: c05f81ad-345f-4068-8fad-08df55cc154d
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|1800799024|22082099003|261026140227099003|10067099003|261022105027099003|261009223027099003|261028144727099003|18002099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: 9GXwT+0NqAC9JPeUvhb/HixORfSedXoW4D49jvzMbHd3CqpAXqyiWDOFsrakX+MrUzbHp9/r8Oos09gjBAkLUhNaeLzgVYsYBbLuES8CBxM3vA9AOLZv+CkYBEO/S17MrjG65Xt7YH66MJuBWatDia3SzgphwAq+S6vr/OSfAJqHHbcK/s62mRVnBFBuCOdhCt8WJw1oRQZEzo9GGvddyuQ6niHpulpaH7xflUVPf4q5qcepzG4lXXrRkJM1UPj93nySxIVa4NIkLgWsWpB02duonLq1GjvXFSZzVg/wjMrMzv1T6hk9OJa8su2B6KidIM62HSE0jL5Pkivo9oWOQjFxNNY6U7U18A/yLDDZNKuiD4OvMZIy8P6f/f189MHC91haXM16p/yE2ZVD5UBsIT3nHu+GYs1vWXCV9DHOJVQ0/jWuzVNEphoPaDF9N8ME2VmrXof59H1b87wZ+Qwp7yWgyx+wlWIIlJoO6jsC9qAVTsnUH6ns8lxz13yh91Or5nCp4jbn7+1gKkWb8raUoToqfp61IZC1asgxAoGS7uZhBMcxJYyKZ8nHPou5BHGTWbmTOu6PgFpH9nBy2aYvW0yIhfsccbHOMghuopdaiOju/RUDSgmVTzxyPGbsP0XNaaqLAPawzEtIEVOeF8KG5oJtck/M1ve/epCz3JJ1xcM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(18002099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QjVFbXhNYTFuUmVpckZSUURtYWtoTFFWaUJOUFprUFI1MThobzVpQ09ENFNT?=
 =?utf-8?B?TmVtdlMra0FCRzYveThDTW9jZmhRUFNXM0trc1NKSmpzalhlWHhkTnRmbE5D?=
 =?utf-8?B?NHVWQUQreFlSQndCZDJCVDVMOUI5V054TUU0ajJYSmxrRncwVTVsbWlaRy9u?=
 =?utf-8?B?MkRjUy9Gd2czMm5oL05vWUtXMDhLWTFTelRiZE85elRKT1VLV1QxbjZhNjZ0?=
 =?utf-8?B?dVM4Zm1UalZ3ZTAwL2RXeGRDSThkMUtSVnZBVEZybXk4QzgrRVJNdUhIV2ZS?=
 =?utf-8?B?REo2Nkx4SDZZREhRN1VQeFRGTU00d3BDSERESGVMZ2RQK3ozNmtVOW45TDlN?=
 =?utf-8?B?SnMxc0Q3NDcwenNGckt0S0Q3WUd6b2ppMzQzRXNVNG5uMk5mWGRMM1R2QU5K?=
 =?utf-8?B?RllsQ1UvS1ppWks5NGs2bG50Q24zL1praStyYjRwL1BBNSt2YTB1dTcyS0Jy?=
 =?utf-8?B?RWZsSXpwVGJTZ2tmK05jSG0yMHZaOE13cC8rN2ZlSkR6YVNqdElTWmM0cVRm?=
 =?utf-8?B?b3RWU2dWeWRkRmJrZDkwR0lxZXlIVXByM1dHMlBiTFBScVZDajYvSVQ5ZXVm?=
 =?utf-8?B?VWxuVFh0NVNpMndIQldINzNlTk5QVGkvWjhoYmpKaGlzTmRNRC9kK0lxSHNZ?=
 =?utf-8?B?YWJjY0hCVWgxYktrUDhtL3h0cmM5b2RKQy9hVWRNNy9XMnBzMk9kaXMydExW?=
 =?utf-8?B?RXFNYUpsZmlCSU9GcGdwL3BNNkwzbkpJVXhEUUFzS3U5N0VMNURLeDY2VlVN?=
 =?utf-8?B?YkswSGNYc3huZS9XUndyLzZEaUJGdkdmTlpxWEwrbldjZlZ6RUVza2lld0JW?=
 =?utf-8?B?Q01abXo3TGk1ZStSMm1YaGxOdzcwdUFOOWE4L1A1ckZIVFNOa3hSSWppa3hH?=
 =?utf-8?B?N05vU3hyQURTN2dtQW03Mms0cWNWRVBCZXJuT2MySHJWcEhORGNLUzA1VEdN?=
 =?utf-8?B?dkZlME8yU1hXMDN3c3BBUTkxV21WZ3NSanlqSys0aTNoeDFMTVI0Z1p2RWh1?=
 =?utf-8?B?UVNhVUgrdXFDWjY0dUZlQk1JRjFFV1F1dHphdDloWHZCTitFU1M2dGRpa2xX?=
 =?utf-8?B?UDFZMDU4V285cS9BY0dDbW1BOGEzMmw2OVJaYzR0TTRXTWpLUE1HU2RUMTdX?=
 =?utf-8?B?ckxTV05aR09nbjU0aDhwNCt0bU9hbkRpeW96YlE5L2c3Umg2cXZCZFRISjNS?=
 =?utf-8?B?N0l3d1JBYkZYbEFYYnpXWjNOQnQxOGgxL2MvUks1RlZpQlpMOFhpVWNPUksz?=
 =?utf-8?B?Lzg0MXRXTkVVeWZjbGFZWHZnUmFJUjlWcDhVdWVOM2FDK0NBcFZBekNxOXA4?=
 =?utf-8?B?ZDRmbXJFaHZuZnhsRDk1aDE2YU1NZUJRUHBYOEJCMzJkM1pJb3ZXdWJ0ajlp?=
 =?utf-8?B?THZoeUJZVlB2SmVaNjFZYUc0Z1NrMzB1OWk0WllPNERqY0cvc2M3ZjNnLzRZ?=
 =?utf-8?B?YWoyMUlZR20rNWtYWmpTUDJjK3c4Z3RBczNXa0JlNHFMb3M0Q0dDaWNDWFMv?=
 =?utf-8?B?ZDVENlBUbUxLc2VjM0ZWUzNoWi9Hc0Z2R0UzV3FrZTNzMkJ3a2dNam52ZTJt?=
 =?utf-8?B?azZqTjhBMlNoaUIrM1ViU05TeDZ3NUdQcDlNLzlDOGdBbHdPa0VJL1BmUGp1?=
 =?utf-8?B?elBsM2RVQVhUT1c5NGFFUFFsKzJDeVYxamczVENtL05TZW5qbWZHNWRpRGdQ?=
 =?utf-8?B?ZmhoQ1lDVHR2RlNjQ3hPb3BIYzdNcGRJOHMyZmVrSWlBNFMzZlZLL09UVUd0?=
 =?utf-8?B?a3VPdzZIRCtNMHhPNEx4Ymx6U3EyY3M3VUNyTnI5V3k2Snl0UFM1dmRYNW1Z?=
 =?utf-8?B?YVZ1TGlNU3lodVNVVDdTU29nNm9TaXE0WVJMMjVwcjBRZ09BaE1HQ1ZkbmFu?=
 =?utf-8?B?YkliS2RrV0I4dS9SMkdGME5LMlBJblRncGlNZTBSeHBhTm5MS3FpWnQyckMw?=
 =?utf-8?B?cEV0ZkxBOXY5bld4a0FSREV2RXVFNEFoM1p0MHFlZ3NvVXI0UkhRTWYzVmZm?=
 =?utf-8?B?OTdZYVVzT1U4cXV2Lzc3R1NvSFN2aXJhRGFGTXdjKzlJUFhrWTdTbFhvZjlq?=
 =?utf-8?B?ekpLK0RubkJwc05OYUhJY3MyY200cTBPckJOM1BPM3pUVXhaRDhRS1BJY2ZK?=
 =?utf-8?B?MjBXdEN0ZTNnUkhGazBYbUFpTXE3dXNpSVNQdjAxOEUzSmJLbmdRd1BoRHNQ?=
 =?utf-8?B?NytwR0l6ODV2T3FOaFdZMXZKNm9OV3VxUjlvdW9xOGo3Yjd1Z256ZUdvWjZ4?=
 =?utf-8?B?a1ZNWFAxZGdLejh5UkErYXFVbTEzSHNGUWxTbkRCTkFJa2x1N2ZGSWlDc1di?=
 =?utf-8?B?YWVBWmF5dFowREFJRDRnRzRUeXhpZzVHaUJtSGQvVHpHM3dqM0VyaWk4Vi8w?=
 =?utf-8?Q?fZGwgZgzhybSf/ow=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7045ECD22086604AB724AE4B83F6E857@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Dj6Ykyrc4/gQuWu3aoLlt65DHPAVGddXDZfV3+q6U0vlteyRYexx36EX9FpXl22/v9tiNkHOWYbxIvkzAGUQ1748ungbYHqrN/56b6J9f++Nfb1yfHBQliMh8a0791X60JVZ7ci4xcSmV4HKT+8nVyAqcfKsdK9zGZEk9zjGbNiAm6zYHChktppv5mGyQCArpeHx6tidW9u+kR1MxVmhe62C6jxI1zPAXPY8/Wh652MGB267DizcUTc0xF2dXpOGD1q2lk86aV0kHHs7yDBy+mX1JszR2ETDjS/fqZsm1zCrNlp/M6/XuXsttd8OpXGO9llKz21RyheALpTNGlYSag==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c05f81ad-345f-4068-8fad-08df55cc154d
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 08:11:52.8952
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iOfjHyPaVGUopWMgditoDi+yE2rHnvDFWXDuMsez91huHeAKJzScJjGS3RmfCmC2GxygzI0yumoPhLm5XS+yCn+2Ke+mqSy2wr16eX7z3fM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB10215
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_001210_601693_8A44C8C6 
X-CRM114-Status: GOOD (  14.75  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksDQoNCk9uIOS4iSwgMjAyNi0xMi0wOSBhdCAwNzowMyArMDEwMCwgTWlrYSBXZXN0ZXJiZXJn
IHdyb3RlOg0KPiA+IA0KPiA+IA0KPiA+IC0tLSBhL2RyaXZlcnMvdGh1bmRlcmJvbHQvc3dpdGNo
LmMNCj4gPiArKysgYi9kcml2ZXJzL3RodW5kZXJib2x0L3N3aXRjaC5jDQo+ID4gQEAgLTIzOTcs
NiArMjM5NywyMCBAQCBjb25zdCBzdHJ1Y3QgZGV2aWNlX3R5cGUgdGJfc3dpdGNoX3R5cGUgPSB7
DQo+ID4gwqAJLnBtID0gJnRiX3N3aXRjaF9wbV9vcHMsDQo+ID4gwqB9Ow0KPiA+IMKgDQo+ID4g
Ky8qKg0KPiA+ICsgKiB0Yl90b19zd2l0Y2goKSAtIFJldHVybiBhIHJvdXRlciBwb2ludGVyIGZy
b20gYSBkZXZpY2UNCj4gPiArICogQGRldjogRGV2aWNlIHRvIGNoZWNrDQo+ID4gKyAqDQo+ID4g
KyAqIFJldHVybjogUG9pbnRlciB0byAmc3RydWN0IHRiX3N3aXRjaCBpZiBAZGV2IGlzIGEgcm91
dGVyLCAlTlVMTA0KPiA+IG90aGVyd2lzZS4NCj4gPiArICovDQo+ID4gK3N0cnVjdCB0Yl9zd2l0
Y2ggKnRiX3RvX3N3aXRjaChjb25zdCBzdHJ1Y3QgZGV2aWNlICpkZXYpDQo+IA0KPiBUaGlzIHNo
b3VsZCBiZSB3aXRob3V0IGNvbnN0IGJlY2F1c2Ugd2UgcmV0dXJuIG5vbi1jb25zdCBwb2ludGVy
Lg0KDQpUaGVyZSBpcyBidWlsZCB3YXJuaW5nIHdoZW4gcmVtb3ZlIGNvbnN0Og0KDQpzd2l0Y2gu
YzogSW4gZnVuY3Rpb24gJ3RiX3N3aXRjaF91ZXZlbnQnOg0Kc3dpdGNoLmM6MjMzMTo0NTogd2Fy
bmluZzogcGFzc2luZyBhcmd1bWVudCAxIG9mICd0Yl90b19zd2l0Y2gnDQpkaXNjYXJkcyAnY29u
c3QnIHF1YWxpZmllciBmcm9tIHBvaW50ZXIgdGFyZ2V0IHR5cGUgWy1XZGlzY2FyZGVkLQ0KcXVh
bGlmaWVyc10NCiAyMzMxIHwgICAgICAgICBzdHJ1Y3QgdGJfc3dpdGNoICpzdyA9IHRiX3RvX3N3
aXRjaChkZXYpOw0KICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIF5+fg0KDQp3aWxsIGxlYXZlIGl0IHVuY2hhbmdlZC4NCg0KVGhhbmtzDQo+IA0KPiA+
ICt7DQo+ID4gKwlpZiAodGJfaXNfc3dpdGNoKGRldikpDQo+ID4gKwkJcmV0dXJuIGNvbnRhaW5l
cl9vZihkZXYsIHN0cnVjdCB0Yl9zd2l0Y2gsIGRldik7DQo+ID4gKw0KPiANCj4gDQo=

