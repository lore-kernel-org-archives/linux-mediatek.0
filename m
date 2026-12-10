Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F83606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 07:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=onotZG8A;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=YtR0xI0o;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=fxa55n56
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z9oiDz5Q/hXMlfnreghKM3zlWE6ITmR+EXVAP5RxwhY=; b=onotZG8AeNv8nEK3iyMe2tK/8J
	OJ7zja59Debc3KRXiEb5Z+mqWCyNkyqu40LE8VRP//wxAGZb5rrM3u8U/NE8sctvSDfcDuoUqIAyN
	La3OxQuvYpmhJ/9KWAc3BYe5th8BNtTJ8r15axRk1X4iQP+vgyotXKTygB0XzAbsHP6ddLaBUaPjy
	SEuFKBob7Y1rdDIgQvGFrrgGhrOlaXMMBtaTzVu09Wf1eqrL9sbuDRnlz3H2kU2jYxK+0BdXKF/LD
	5QmrVZu7Mfw2F7jCuCsGNVeJCOPsvd0KJFoccQOwoy9FdZE1aO+O4LAOilde214o9i2+sEfRzNrRR
	G8/XndkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYFm-0000000E14H-0BDZ;
	Thu, 10 Dec 2026 07:07:46 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYFj-0000000E13q-2nfK;
	Thu, 10 Dec 2026 07:07:44 +0000
X-UUID: 62e2a542f46811f1a36277631523a8d6-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=z9oiDz5Q/hXMlfnreghKM3zlWE6ITmR+EXVAP5RxwhY=;
	b=YtR0xI0okjVDpw2ur/R+XBTgvILZof82Nw+zYn2hucHNznsU7A9kXc8MHmN4cotUmvCyw9wjn4muv6cf06HFrfL9a/iYuoqxCGksWxRVpSJHCF+0wZs/XY1cr9FFmRvKFGAW1zA+GAeDis8gIYn1A95YrB3/VOFhA6dwjyVw1Sw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:e855cf45-b11e-44ff-a008-8103895444ce,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:a8c4df8f-63ee-4aa9-ba42-3c3441d9899d,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 62e2a542f46811f1a36277631523a8d6-20261210
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 4648261; Thu, 10 Dec 2026 00:07:39 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:07:37 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 15:07:37 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FNkXg+yibAW0Rblb6H97SBRZhRi/TFb3/HPGjNo6fOAN6W4Yi61NUNuAufTDQbHIq3DMelX9wyJXQwJyK3gygsptcz673SXvR8CoYfswkuNnTHPBm0GgA2qAbGAgCgw8Da1yw50Wv30RrvFjHW3du45ffDoRNTbKDvOHYgEiIl2rM0KmU5BzjbDG3jhsK1nOESEAHmTgG9iE0otpK3EOe6Sb/7FjfPtINtvDxOQff+U38HOKYmrIqiYU6yulO26j16Ep8gEILN88Gko7N44/sO0pN7aSo5Kahw2fCtUiVXUrXPABnvUoBHx8jutaYVs4D560wYz0B9w5vLBhg8DgIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z9oiDz5Q/hXMlfnreghKM3zlWE6ITmR+EXVAP5RxwhY=;
 b=XeVJY+VdYZGasvig0GYFU1Zw+Ck8ig/lJlqccHCA5GVLCXRkuSWZvToYcMcKI2U5SbbEC+3PJPXQsYtJqOyOyfCQRtK9DayPY4E1TEHVGkqlK0IDOK5iNyRXBkDPMNzBya4KF2ApIQzur4OhgYnJ0pEe2ndDkYQMJB0AYvR6Br/OtnR9TxAs5TzZKB+wowSA1TebHeRyHKs8OJjWmDAJcG6/b/eI3N8Kom5VkXcJSE7AzCpBCEM+YpQiINWDAqC0WB2CIrY2V40scMRQqoUNqszm8aVX81xmzk9eBaASrcCUo96kj2FUtP526JtepKWwEjXNX9ZhzyloZy8l3iM0zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z9oiDz5Q/hXMlfnreghKM3zlWE6ITmR+EXVAP5RxwhY=;
 b=fxa55n56JJ61Oe0JbQl20CJNfjk9DJmqg2vsJLFMezYY6L1D5G3FVabqPwRt+KsNaohuf2kTyZinyWPrBauHp4VLgEwn2yAUYyZ548eVgIWHHOFyC/Js/w0liRNF13ixOQLRnweDJbvqNOErx5BaytbQmSrp01NmeMUS8HK6TxM=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SE3PR03MB9356.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 07:07:24 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:07:24 +0000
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
Subject: Re: [PATCH v4 09/14] thunderbolt: Make PCIe NHI support opt-in
Thread-Topic: [PATCH v4 09/14] thunderbolt: Make PCIe NHI support opt-in
Thread-Index: AQHdhJNnrS9lFEkYhECghNVXb+FR67dUP4UAgAGgPAA=
Date: Thu, 10 Dec 2026 07:07:24 +0000
Message-ID: <a6b3ef8ed1aef85fa421cb46792357ca9b591a51.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-10-chunfeng.yun@mediatek.com>
	 <20261209061258.GC210128@black.igk.intel.com>
In-Reply-To: <20261209061258.GC210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SE3PR03MB9356:EE_
x-ms-publictraffictype: Email
client-request-id: 7f7cc42e-5c90-4dda-99a1-27a562654b39
request-id: 0f9dd9a1-a522-4186-4a39-08df568c3dc9
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|261102130727099003|10067099003|261021121427099003|261026121527099003;
x-microsoft-antispam-message-info: Tm/hd7bRDAuF1JL6ugfE5SLEeU+Rf7c8QptqJiGGN0pf82+EwJw+8X/4yZciqwDor8pmRgzGYb00NvWyf8lzgz7o7K2X4d3YKLmTq8wazjAr5BPfli5+6FFDGRHKSv4D7RO0Ty8hX5NdX+IVpA/fZBT5th5WtFYCVUTSEjqCxhJkro6xWD2YGHdTZI2m6Xl8uUwu59ZKwER4o8eLPj1Sj+UjXaY1S72G+cnuJGmCRytOZSqh2ij8ejvpcGx3lmMLi+FLVPDjtZaYxT8mQEfZFVCgTy85Pxq3IFvjeHOTGG6kaIkX7cjrq0a8aySnv58PRz2nCM7nK0QeH+zZeykB+Y/jQmVpwJ7AnbfWaZsAbFPgIkQXH33w4/Oum+UxO9A6i3WHRxv1sxmHneOHCbsCSVC7FiPXZVvbxUw3FOukmh4Q7ZOXbG0ltl7P0C+I/exGibFY7lJSNzzVAbJ0F5lElweKRmHf8tK98l1tnjyz/Oaj9ey66VkUv/Bhjhuo96ywwor3LfBSdGgI8vMYyFV1+AMMYfl7KMBuSdTSIQhlfSysJ9jqCelsPzMWzJXtu32KzWNT1aCm0ml6ZwGCEQeSlZvG26R3OGKnuoOGsNLY3AXgA+Q3RtWrSDkO9JlGVlaMZKucG1xF06VTM2kz2ahYnCPEKQ61j55Wvc5rVCmtl7c=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261102130727099003)(10067099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eWRkUVFQOFVnQUcxT3RHd2lHTEk0QmVwZWpyOW1KWllmbWJIQ0cwd2I3UitP?=
 =?utf-8?B?QkFLZzk0SGd3SW9WaXZhUWtKWG1UVExwQlhjbGNkOEo3YXpSRFJaQTFQcElZ?=
 =?utf-8?B?bnZvTWFnRnQ0WktKSUVzeEhWMUErU21PRDRZLzkrbm1Td0pId1pVMmhWUCtL?=
 =?utf-8?B?cjFNZEJzNkJUUkQ0R2dQYklmcEtic3lGbW44M0dBYmRwNXoxT1I3Yng3YzVF?=
 =?utf-8?B?eXRHYWs4emIzUTQvZmpyeG9Wc3AvU0FPdjNEN2JEbkgxcW93U2N1Y1g5eGNE?=
 =?utf-8?B?VVBHOHVoeEVibjVWRjlBQ1Z0ZW1QSEdGb1I0ZzNmSUpLb2d4b2xLSlZIWjlO?=
 =?utf-8?B?NU1kR1FicTNMV1AwRVZOVENsaUJPbGZCazgzWU9lWlgvUEY5VWVjZDVCZXlC?=
 =?utf-8?B?VEhaYzZ5ZmlzaDYzQmNNRkxUNDY5KzFWWXR2VyszNE1zTlpKZVpBcGRDblps?=
 =?utf-8?B?U1pxclg2eVVNaitTMDlUMG80MVh5NTJLK2VFK2JLVXkyeXY4dHVTYytpVjhx?=
 =?utf-8?B?SjBscCtqMklNOUkyMk5RZVpvLzhOVkgwZzl6NkQ5T01CWXpGQzNZM0NiOHFo?=
 =?utf-8?B?YjVaZDZYUElqcDBiRklFNTgvc0tjTys1cGVVMmNiYUNRZi93MVRJVURmbTh1?=
 =?utf-8?B?aE9pRzMvdHEwQmVISW8vMTMzaDJRbkUxY0RxWGFMZG1oOWkxYzlqNGtWcVA0?=
 =?utf-8?B?OVJvd2RHbmliWWJMeTdXU3QwazdDTXN6NjJ3QVZEdzI1M25GVHI3MldnSHpR?=
 =?utf-8?B?OEJaa2R6SjAzb2dGSHA2Mng2ZGxUL0MycDluejJWZkFQRjI1RGJ5QTVEWlpt?=
 =?utf-8?B?Ri9vT1JUTStNOXVqbmVSQUhpTlRxSUVCNitDMlpIRWpoM3IwdWIyNkFjLzZ5?=
 =?utf-8?B?enpodzI5NHAyNEVDTG9xc3hJUmM0Ym1hWUYvVHEyaXpndlhoRlozOWduOG9l?=
 =?utf-8?B?RUN4enhMQ3dQWWdDTkM1Q01SdG9wS3FTZkZWYmRDcUx3NG1YeFdUS0U3Qm13?=
 =?utf-8?B?OWZ1TkJacFBHVGQ4cytjWENnd3BNeHBjWTBGR1d1OS8wT2syUFE0bXlvT0p6?=
 =?utf-8?B?Q1ppeDd5dis3NHpNSGZjTi9LNTRHbVdCYmQwUUZUTUNvQWVFWEpWd3o1VzFm?=
 =?utf-8?B?SHJiR0w0b2NMc0RxRXJvWEw0dzJHZnRKN2hLbmJIWUJvU1VCbTBpdnJIbjR2?=
 =?utf-8?B?eXpseWlzdVliTTRnWDU5Ui93MnBSSUNUNEYyVnF2WXEwTGNqSDdMMUUyMnhq?=
 =?utf-8?B?ajIwUGxRL0V4cDkxK3ZQbU9YdlpMaUdPM3JFSCtucHcwci9NaWVMR3RnYWNj?=
 =?utf-8?B?OUlML1VGS0lKT25MM2VvY1JuYlBpbkZFdWdWTDY2YW83cFE4NnFwMi83N2pL?=
 =?utf-8?B?WFNYVjZrZnVROG8reTZ2c25lVSthU0huRGtyK3dZOWZucEdIRnpWMmdkT1h3?=
 =?utf-8?B?dHRPMlV2cGJpcHlaL0dDbitpZ0E2cVZmVzhOUndtaWxJQjdMM050SlJRQ2hU?=
 =?utf-8?B?M3lwNGlpaktaZFR2eEhWSGhZMnd6dmc5VE5qRXAzTURRTzZNZ3prNTZSWUF3?=
 =?utf-8?B?MDRCSEQ0dCtiUmp0ZTFIc2cxOGF5SEpwa2lCdStjM1B4bDNXdW44U2ZiZFBE?=
 =?utf-8?B?SUxmVXR1UTVsWEdZUHliaURqZ3dBRk00Skd3ZjNDTkNSNFVZaU1CNk9jRnVz?=
 =?utf-8?B?MzNhMzZvYlI4b21RbXA2Mk1xZzFOTWVDbUhocXlVK1lTb29kRkg5WDVjZVBh?=
 =?utf-8?B?M2E3Ykg2T1duN1k4RmZGU05jTVVlTTMrdFY5eVBWYk5OcDNFc0ovWVdUSlFE?=
 =?utf-8?B?UHRjSXdEUXNsR2dqbWFkaVpFd1FVbkpSUGZnWjc4NTl2VlRPYjQyWTN1MzRF?=
 =?utf-8?B?QVlsVEZBVTJxK3g3VnMvWU9FeCtBdFpBMTYwd3NtcXBzWG9KUTNJRkFoeWJG?=
 =?utf-8?B?c0NGNVloQlhJaVNGWExmWjBlQjdrbGNQU0hza3RJcG9IMERCaTgzais4TGQw?=
 =?utf-8?B?TzA5NFVxcGlWdmppUnZEVTF0d3J4QUJ2WVZZM3BvMHFHcTdwMXlRcEhyMjRC?=
 =?utf-8?B?Y1BwQTNjUzN5ZGdxUnh2eGVtK0tON2lRZ1VXYmxDOHROR3RlL0dGcUlGMlh5?=
 =?utf-8?B?ak1kUk1SdnJHQkxIWXVJL010bmhpdEJrQkFib3Z1c2kwQ01kTERXOXJGZUZZ?=
 =?utf-8?B?NHF1NnRqYVlJdDUzMkZiUlV2LzZSbHZrODJJMkluTzlHRTZPZVVpSTJObG54?=
 =?utf-8?B?SlFPU0pWRjZORmFYNHZlWVlrLytDMDVLRCsyMFFkRDg5NjhRenFDMjQ3K2Y4?=
 =?utf-8?B?ZG1OandvVXNjNkkyY3VWODNsSUhEV3JWUlZvWFBWamd5Y3FxMmpGU1paZkdN?=
 =?utf-8?Q?Qx4G/iHMTceASfM4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <739EB636EAEF714EB64A03F27B7DEDA8@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ev0PmKx1lHfxZjG2rBLYD+igCXGgFcG7oNDOiDu6AIA4WLDrJCh9y9nBaV8k3pl6yjo6sM5c+d1eDRp512E3IG8yGbDCy76MXh/ow+xNetZzgRex40FeVAA+1TNVIrhGcfE8EwjPz+UyU6GBGFopenKH3aBmWcTyXFWyQQzWsRr3CkPkYiFp74R3Ex1Wx+PL01s+zmLCcQhG2nbS7hm1n9dq7LRM0DIzkQoNdO0XNA2sQE0Quy9h03xJjzrgrmMhOKtXXTPUGnhosjjo0PeR3eHRVottQKOD92jqgDVqeg84nJLS5wWDEn9A8bkfWnw711WmmPzol82L5EdNLiEjbg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f9dd9a1-a522-4186-4a39-08df568c3dc9
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:07:24.1755
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3WfDjtRuzMpvVMqN4kt8zZIQdJAfSTYiloSLeyqWDC3lvcuDCto57m4F9Z5yHJ/35xLNyeH0k2A7quHjtYyZfA5blet6IBwissPSh3aqF6w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR03MB9356
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_230743_756684_4DE69B4C 
X-CRM114-Status: GOOD (  18.06  )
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

SGksDQoNCk9uIOS4iSwgMjAyNi0xMi0wOSBhdCAwNzoxMiArMDEwMCwgTWlrYSBXZXN0ZXJiZXJn
IHdyb3RlOg0KPiBIaSwNCj4gDQo+IE9uIFNhdCwgRGVjIDA1LCAyMDI2IGF0IDA0OjMzOjM0UE0g
KzA4MDAsIENodW5mZW5nIFl1biB3cm90ZToNCj4gPiBGcm9tOiBLb25yYWQgRHliY2lvIDxrb25y
YWQuZHliY2lvQG9zcy5xdWFsY29tbS5jb20+DQo+ID4gDQo+ID4gwqANCj4gPiArb2JqLSR7Q09O
RklHX1VTQjRfUENJfSArPSB0aHVuZGVyYm9sdF9wY2kubw0KPiA+ICt0aHVuZGVyYm9sdF9wY2kt
eSA6PSBwY2kubyBpY20ubw0KPiA+ICsNCj4gPiDCoHRodW5kZXJib2x0LSR7Q09ORklHX0FDUEl9
ICs9IGFjcGkubw0KPiA+IMKgdGh1bmRlcmJvbHQtJChDT05GSUdfREVCVUdfRlMpICs9IGRlYnVn
ZnMubw0KPiA+IMKgdGh1bmRlcmJvbHQtJChDT05GSUdfVVNCNF9DT05GSUdGUykgKz0gY29uZmln
ZnMubw0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3RodW5kZXJib2x0L2N0bC5jIGIvZHJpdmVy
cy90aHVuZGVyYm9sdC9jdGwuYw0KPiA+IGluZGV4IDk2NTk4OGIxODYwOC4uOTY3MTdhMGE5NGIx
IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvdGh1bmRlcmJvbHQvY3RsLmMNCj4gPiArKysgYi9k
cml2ZXJzL3RodW5kZXJib2x0L2N0bC5jDQo+ID4gQEAgLTksNyArOSw2IEBADQo+ID4gwqAjaW5j
bHVkZSA8bGludXgvY3JjMzIuaD4NCj4gPiDCoCNpbmNsdWRlIDxsaW51eC9kZWxheS5oPg0KPiA+
IMKgI2luY2x1ZGUgPGxpbnV4L3NsYWIuaD4NCj4gPiAtI2luY2x1ZGUgPGxpbnV4L3BjaS5oPg0K
PiA+IMKgI2luY2x1ZGUgPGxpbnV4L2RtYXBvb2wuaD4NCj4gPiDCoCNpbmNsdWRlIDxsaW51eC93
b3JrcXVldWUuaD4NCj4gPiDCoA0KPiA+IEBAIC05Niw2ICs5NSw3IEBAIHN0cnVjdCB0Yl9jZmdf
cmVxdWVzdCAqdGJfY2ZnX3JlcXVlc3RfYWxsb2Modm9pZCkNCj4gPiDCoA0KPiA+IMKgCXJldHVy
biByZXE7DQo+ID4gwqB9DQo+ID4gK0VYUE9SVF9TWU1CT0xfR1BMKHRiX2NmZ19yZXF1ZXN0X2Fs
bG9jKTsNCj4gDQo+IEkgdGhpbmsgSSBjb21tZW50ZWQgdGhpcyBsYXN0IHRpbWUgYnV0IHdlIHNo
b3VsZCBub3QgbmVlZCB0byBleHBvc2UNCj4gdGhlc2UNCj4gdG8gdGhlIGdsdWUgY29kZSBhdCBh
bGwuDQpJIGZpbmQgaXQgaXMgY2FsbGVkIGJ5IGljbV9yZXF1ZXN0KCkuDQoNCj4gDQo+IFBsZWFz
ZSBhc2sgeW91ciBsb2NhbCBMTE0gdG8gZHJvcCBhbGwgdW5uZWNlc3NhcnkgZXhwb3J0cyAtIGl0
IHNob3VsZA0KPiBiZQ0KPiBtaW5pbWFsIHNldCB0aGF0IGlzIGFic29sdXRlbHkgbmVlZGVkLiBF
dmVyeXRoaW5nIGVsc2UgaXMga2VwdA0KPiBvdXRzaWRlIG9mDQo+IGdsdWUgY29kZSB0byBhY2Nl
c3MuDQpJIGRvdWJsZSBjaGVjayBhbGwgdGhlIGV4cG9ydHMsIGRvIG5vdCBmaW5kIHVubmVjZXNz
YXJ5IGV4cG9ydHMuDQoNClRoYW5rcw0KDQoNCg==

