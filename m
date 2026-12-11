Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF52606A33F
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 05:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z+8nNOcm;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=cm8TnSOo;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=VHtSa0q2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ss8S8M4nAzbjOGrE2tlMnK13qSPuYC4LixFI7RVhd1k=; b=z+8nNOcm4G7pNWRBcb32yHmcwm
	WvMZnHEqqZRN3uOswqDXLzPJ0rKmGLQrwgou+reVeYwEdLU77AVwMEdGE/2PdCSvrXKIsefp1O2e7
	6B5O7DHKvftinfj12VNYkmb+acmWVnpvEJcCg5Okw2qDPE+Ajl3G8D1sMrsz0m7SlGbesovOg8wev
	VyQJH9BYITfERM5LzmKdMt3/AwLejowjoE6uTl5+QHmLPaGja63JToe50gRndw9I3IJVKX8FCc/u2
	q2kEvqlSnX0PBlpqo2lqUXu/mHUyNwTYDdc1tjxQsK+hWO/vY/nw9EQ6YZJhcGd+yRMDAV4Q7dJM2
	i0bbfrQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtRb-0000000HM5r-1TJR;
	Fri, 11 Dec 2026 05:45:23 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtRY-0000000HM5J-1db6;
	Fri, 11 Dec 2026 05:45:21 +0000
X-UUID: 0958f6caf52611f1a36277631523a8d6-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=Ss8S8M4nAzbjOGrE2tlMnK13qSPuYC4LixFI7RVhd1k=;
	b=cm8TnSOoSOCzub6oHkr48bZrlMmLFUX0inG6lZiVWrr8/KX1ESsSvGZwNPAUMpwVyIEITKnRwFEL45Zv5XYzBIMr18+McBjFgOJuIh2YTu2JR2NJzmjOaYL4NMCy028Vpd9kK0Td1uF821xYOJ7t2i5z52KKIswP7JRwfgeCsFY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:55762d8d-9c8c-4446-870d-b87e03376420,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6374a9cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132,RT:0,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0958f6caf52611f1a36277631523a8d6-20261210
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 675189859; Thu, 10 Dec 2026 22:45:13 -0700
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 13:45:11 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 13:45:11 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CbVZti2ukilR775lHPUgXDAEYF5Z8d8aB9qhus1FqOubgXxPK1D5RFjrHDEm4NDAXzV5BvhxV8b0QjW8+WFIduINVrobmW8wMsskWvsmiv54Z5TfopypYwFMI8EYlYPxJJD70dNFu629owuKJXuRCZsXYTakUrIzIX67eeanWV9Lnr4enkPaFuvq0bchCCTZ5zTn2OgGL10G8BTfBpVldZ7HRfT6SYuH1eCuJvAEhbIXZcSzKA5lp9fIDH3lj1GIlQ9sCfjdUk+ovaRPK0/GJH0fBcBR5mRHreM5OITcwUe0sVxl60vqZp0gAfVKa3IWTzR+SYpRZyins5zSlgyy4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ss8S8M4nAzbjOGrE2tlMnK13qSPuYC4LixFI7RVhd1k=;
 b=Rl8A3Arv6iWqJ/MTMzefussB9LQJEFcJ+xX50A1vFMT0kgyGThEUeEXRga+WzYofXTwcKGraRF1vDOZfTXifQ0y1E1RBvtXFVXeuncE3IO8E4J6vRJDOjytNs5kFscjAYo10inp5+ugAsXu8E/Hwb5e4haD6EaChySDrJkYi/LV4EzsoXSXP9kFbx+UP7aJHYW8iusdxbdaPFIboZs71clRsiPR0vSoucv25gT5rngsZiqqQJ3IhCBKXddEIqXS6tbofgtd/fPgqcWru5CGsCqPLC4LvF0BcfoWumkSfEnfWV6ihMj3RkCCsoDyoV5PLdR7jyq9epmmICw799v6W1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ss8S8M4nAzbjOGrE2tlMnK13qSPuYC4LixFI7RVhd1k=;
 b=VHtSa0q2vQUnSlGZkJhQUK0cw4UP8kHXxai4qfwzsXqA0azWELB39v1r/DaOkDTeeZODCKl/d+nNR1tAXWXEac/bm5SQzJZUnCk/N6doyp9aLy7Br3ZJX5HffeUgbL9CYfzpCTVv1gseq/77Z+LNhdgzy/tGif9iNqAbWa8yMIA=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TYZPR03MB6623.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 05:45:08 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 05:45:08 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "westeri@kernel.org" <westeri@kernel.org>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "AngeloGioacchino
 Del Regno" <angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "mika.westerberg@linux.intel.com"
	<mika.westerberg@linux.intel.com>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Thread-Topic: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Thread-Index: AQHdhJNiqtwCIDvLfUuJ8xiukEYJ07dUQxeAgAGwLICAAGepAIABAXkA
Date: Fri, 11 Dec 2026 05:45:07 +0000
Message-ID: <672879474ec30ff20775765f5917f87d6fd41d0f.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261209062545.GF210128@black.igk.intel.com>
	 <84e49d1e00fd7cf5e8e24e2a6d289e3048c6a59d.camel@mediatek.com>
	 <20261210142334.GC14338@thinkpad>
In-Reply-To: <20261210142334.GC14338@thinkpad>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TYZPR03MB6623:EE_
x-ms-publictraffictype: Email
client-request-id: 89263904-ad45-4d68-a42f-9404b6480737
request-id: 5c4f62a0-b139-4452-898b-08df5749ea02
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|11063799006|56012099006|4143699003|6133799003|3023799007|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003;
x-microsoft-antispam-message-info: XJDSmrpRr13tfHYPaTrrMP4GLiXhv9bG6j+JLQ9J2QlHVZgXKaeSR5kEpZMK6IiDmUoxbwjT/ONrK/DsRhu4BWHNYzeXEHsZcPGkbKmYTPzVkC5F8nPQb/2oMg59nd+cunlrzeXSkUVLqXO1uPnDSdfBTMyyVMjjzUgLyd7lUOqnPRviOgLOcVPbpxmNymaZq0HYsd+Y/NOcBcXJJifDd9ti4aLDQxQ3Rttm7jxSAPKvH1Z6BYWMD/2cb2ciFgYoLrfP9QyZ3BLFHW9561dEqZyaZiibQW/0yNNFqbz8klFZBb6vdH/8ZcjRqNSyQq8M+/1gGHXaOA4Iy60J3RrMXV4LQU6BVJuDtmjjgwE8Ufq/Ui1dqXpiqoougutNajoazuBwtv1MyKL14EJVhDJvFjn2FvPeDvyKK1/EVvFfADtbt2BV1yaAXDxI6wRLBnHVnR9i0vvP4066mQXA6GqvvCqGg8LYM5RFbQ+dGSXPqoe1RGdisn9JnS4vi/oSur2HDmMmfYP3rCC4TfygN2tVH3+CCS5u5Xqyc+MxyuD/9omvjn0QCLkBCmuWLJV7zEPRQdB/2HC1VGETjFqeD/pWuKaRkF4l+hK3JJPWIHCHqV4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?azNNQm1TbjBTRHRBckhnYWpGUnh0OG85a3RxM2NWQXpocXRhMmNkUW1XZWIy?=
 =?utf-8?B?TjRLRjdEUGdTaGZjdXdwNXBHSXd3ZEZxTFppd2tBMlVJTUhlcGwwMEltRGNB?=
 =?utf-8?B?Q3hINlNNQVlBM0MxUEVTaGplYTFsVUlzRTdNUGFiWkxkVHNKdFM0aEVJRHdZ?=
 =?utf-8?B?d3VaamZQanJtNm1pQVlJamhYOFA1VGhEQis1dWk3U0VBVmxRdEhkTFp6R1du?=
 =?utf-8?B?YzVETW9XTUhCa3ByNXNVekhaT3dLckh6Z0VxUi91M0pEdEVvakRlRTh5L3or?=
 =?utf-8?B?M09sdXJTV1VNcjNnTSs5N05XOFRub0tLSFgwNEVrK3d1MlRrZ2pHYURSN0dp?=
 =?utf-8?B?U2FEVkpkdDZmZHBOUjIySlFRQk5BTVRBNkNjWk5BUis2V1FqVWxoOXVyNlYw?=
 =?utf-8?B?aWtvWjlwS0xQeHlzZTA3cjlZQlI1N0lRUmU5dFRBZFBMbmNqUHQyaUN4WHpu?=
 =?utf-8?B?WmlVZWphKzl1RjJvdWYxdGV3NnduL3MyUDRWN2JvZFBab0pPVURjalcxRzl4?=
 =?utf-8?B?V0dzQXBYTXNld2VuT1BoQWU5cGpVYnFZYldlOTE1aTIrTVA4V2h2QzlEaGRE?=
 =?utf-8?B?UGc0Q29PQnpVQThTcDZWU0hXYmxEdWFiTkdWVzh6ajlaVU9kWjY4TFZCd3ZB?=
 =?utf-8?B?WnZnQ3U5Q3AvTzNBdXJDOFcrbzRScmJYME5RUHhjMGxUZ01lNlpmZUwxaWpQ?=
 =?utf-8?B?dGFmSFgvQTlmZXFWZWEwODJzMC9aeUZNSEg0MTQ5NTlQM2pZOEJraFFPNUJo?=
 =?utf-8?B?ck0xTTZEUE90cXpPeWE2R2g0Rm1pbnBXZUd6L3ZJVTV1YU40Z1k3dytwWkFY?=
 =?utf-8?B?WTRCb01WQUp5U2N3b2UwVUlVM0RqaU05SFpyM0RKeDBJTUtXR003dGhmQTVW?=
 =?utf-8?B?SzZkaVdlQ1JsRUFJK2c2OER1enZjZmtpTXhSczNPcVhzK21KTFhRRXhSVit2?=
 =?utf-8?B?c04wYkR6bEtnaWJQQVVUbVBxYmkwQytSTzZkTlV6YXJ4TzVOQXljT2ttdjdN?=
 =?utf-8?B?cC9WYmM0Q1E4bGFVRTF1VStRQ2d3NHdkSjBUSjc3TUVOa0kySmNuV3ZFNkhs?=
 =?utf-8?B?N3RubUhabGRwWThMZlhUYTRob3dmQ3dTZmtaa0drUFdmN0pxdTJsWXBoUjFP?=
 =?utf-8?B?T3BxOXpncVZMaGlySm1PQTJSek95M1NmTmQxbitHMy92UkxPaXU3RHFkSUF3?=
 =?utf-8?B?ZkZadkZzcVZSY3JqWXBiSXhwWG9LOGt5V3V1MkxMZlBCbUt5RWlqQXVIR0VJ?=
 =?utf-8?B?c3l3Q3dCUngwZDIrZzZWYk4rSnJvSllkOE0zaUo4TUhCVExmNjRWRjkvMTJK?=
 =?utf-8?B?UENlejIrQ1BQd01HUng1WFlXWWg4Ym1qVDliMmdoaWlwdktIN29vcjllVE8x?=
 =?utf-8?B?eWZkYk5mb3JoL3IzRkdaa0Y2a0lWZ2l3RjQ5OXZKZW4rNllBV2hwK3dVd1c4?=
 =?utf-8?B?Z3NYT01oa1JSZnhxVVVtS0wvTW5pZWNxbU1YMnlILzlYQzIranU2b08zSWZG?=
 =?utf-8?B?UXBHYnlyZi9HVXFwT3JHZVhRMm1Bc3psOGl5KzdLam1JKzRjcEI1ekRmcUQ4?=
 =?utf-8?B?RVo2SUMwOEVmNk5lSTk5RW1qWjlwMjFXQmJrOEdGQkk5TWVyNzNiaFJTYUgy?=
 =?utf-8?B?NjlidFcxblREY1ZvWE5HcFN3TWFVdGEwTDZUMlFRZHdzTXhtRzZ2OER3cXNG?=
 =?utf-8?B?aU9mNUg4NDd4L20rdFNKSEEydXVTTWgvdUhhTmQvM1RaNFFwTzB2bzRLRlJB?=
 =?utf-8?B?V25tUUhsQnlQbGM3cHVoZGcwclp4cm55RTV3WEY5VzJCYnQwRG5pWmVRT1lU?=
 =?utf-8?B?V0xWZVVIOXNlSWd6aTlwUzAzY21MYjlrV2JHY2orN0h5YTF2cFJVWVJjTGpl?=
 =?utf-8?B?aHZ4YUxtaTB5SDVmNngva3RTc0JvN3ZRYUVKNERPdnFHQ01qWEsvSFk3dHkx?=
 =?utf-8?B?UEFYd3JCWTdaK0ZLeGlGSHkxdU1qaFhobVRTV3JIL25lU0tLZ20wamhLVzBH?=
 =?utf-8?B?UUFKWXB4UTdQYTNtbmZobVNKdVBJNU5wSjBVSmpYY1pkaTM0N2R0VGk1VzVE?=
 =?utf-8?B?Zk5jZG9HNTJ4N3VCUEdNZDlPNEIxR2VlVHFYWXJ0ME10dzJsdlAvVmYxUFU0?=
 =?utf-8?B?WmZYUW01RG5tRFV3eVovRUl4WVgzTG9zLzZmdUFNdHF6di9takpubCtrMGpi?=
 =?utf-8?B?Zm4yNStPUTA0dkdpREJPV1ZXMTlUWE84ck5qYXRncDhIRFFFU01oRDZlWS9Z?=
 =?utf-8?B?c1lsZ3M4bnVSY0ZUZVJtZTNvY1g4bHRkTzVWcDE3QkQvUVBvTFUvL1dwc0dj?=
 =?utf-8?B?VEIwWDNHQVZGcWxhazV2aUZBbWszaXMvZ0N6Qjl3MG5FcEhXaURad2V1OUMx?=
 =?utf-8?Q?UoJnpKraSgCo7SGI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D9655242A55C924F8A0218AF419EA70F@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hEX22Xyrh7rXSS64oRzJfeQ6bVxE7JyKWrCHDqRCGkhgAp81HHwXHjr3yYkLUZNlBrMtDogzL3zvmWWMpShamMMHnq4GpmTr+yjuK9YJy9WRSO0D+8jInjFE2QxpLEPg/SL3dE1XyTBEbWQpmML2B2dIc1Sv6THO9cKe7CEfUxdEhcSzQM5Z89cVpHP387wUIQfU6G7WZzmQDrqwUfF7y4jAxpvN66DIocJLoBsUNtGsMz0Zhsdq+Jc4RT0uONn7he66XWNMLzrlgjiQiCHQwUVZC0PVNBWNQ2owqlrsn27H5AlRpO+UuvjZ4XUyASch5/scAvNIWOBx0dQcL0XzJw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c4f62a0-b139-4452-898b-08df5749ea02
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 05:45:08.0008
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tLbpchGH4Gv57RlBWFSJR9sVDOqvkVSjWJVu83ZFReSHU1Wkq2DGpFaEl8jSwHqVayznmGIzqicT0GT3TnSbWkSVX1jNn6zvCtM454hjoPA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB6623
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_214520_451690_C52BFE8C 
X-CRM114-Status: GOOD (  25.57  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksDQpPbiDlm5ssIDIwMjYtMTItMTAgYXQgMTY6MjMgKzAyMDAsIE1pa2EgV2VzdGVyYmVyZyB3
cm90ZToNCj4gSGksDQo+IA0KPiBPbiBUaHUsIERlYyAxMCwgMjAyNiBhdCAwODoxMzowM0FNICsw
MDAwLCBDaHVuZmVuZyBZdW4gKOS6keaYpeWzsCkgd3JvdGU6DQo+ID4gSGksDQo+ID4gT24g5LiJ
LCAyMDI2LTEyLTA5IGF0IDA3OjI1ICswMTAwLCBNaWthIFdlc3RlcmJlcmcgd3JvdGU6DQo+ID4g
PiBIaSwNCj4gPiA+IA0KPiA+ID4gT24gU2F0LCBEZWMgMDUsIDIwMjYgYXQgMDQ6MzM6MjVQTSAr
MDgwMCwgQ2h1bmZlbmcgWXVuIHdyb3RlOg0KPiA+ID4gPiANCj4gPiA+ID4gQ2h1bmZlbmcgWXVu
ICgxMyk6DQo+ID4gPiA+IMKgIHRodW5kZXJib2x0OiBGaXggZXJyb3IgaGFuZGxpbmcgYW5kIHVu
d2luZCBwYXRocyBpbg0KPiA+ID4gPiBuaGlfcHJvYmUoKQ0KPiA+ID4gPiDCoCB0aHVuZGVyYm9s
dDogUHJlZml4IE5ISSBjb3JlIHN5bWJvbHMgd2l0aCB0Yl8gYW5kIHRiX3JpbmdfDQo+ID4gPiA+
IMKgIHRodW5kZXJib2x0OiBJbnRlcm5hbGl6ZSBub24tTVNJLVggaW50ZXJydXB0IHJlcXVlc3Qg
YW5kIHdvcmsNCj4gPiA+ID4gaW4NCj4gPiA+ID4gTkhJDQo+ID4gPiA+IMKgwqDCoCBjb3JlDQo+
ID4gPiA+IMKgIHRodW5kZXJib2x0OiBFbmNhcHN1bGF0ZSByb3V0ZXIgZGV2aWNlIHR5cGUgY2hl
Y2tzIGluDQo+ID4gPiA+IHN3aXRjaC5jDQo+ID4gPiA+IMKgIHRodW5kZXJib2x0OiBNb3ZlIHJw
bV9jb21wbGV0ZSBidXMgd2FsayB0byBkb21haW4uYw0KPiA+ID4gPiDCoCB0aHVuZGVyYm9sdDog
Q29uc29saWRhdGUgZG9tYWluIGFuZCBOSEkgdGVhcmRvd24gaW50bw0KPiA+ID4gPiB0Yl9uaGlf
cmVtb3ZlKCkNCj4gPiA+ID4gwqAgdGh1bmRlcmJvbHQ6IE1vdmUgSUNNIG1haWxib3ggZnVuY3Rp
b25zIHRvIGljbS5jDQo+ID4gPiA+IMKgIHRodW5kZXJib2x0OiBEZWNvdXBsZSBJQ00gcHJvYmUg
ZnJvbSBOSEkgY29yZSB2aWEgLnNlbGVjdF9jbQ0KPiA+ID4gPiBob29rDQo+ID4gPiA+IMKgIHRo
dW5kZXJib2x0OiBNYWtlIG5oaS0+b3BzIG9wdGlvbmFsDQo+ID4gPiA+IMKgIHRodW5kZXJib2x0
OiBBZGQgcGxhdGZvcm0gTkhJIGRyaXZlcg0KPiA+ID4gPiDCoCB0aHVuZGVyYm9sdDogSW5jcmVh
c2UgdGhlIGxhbmUgYWRhcHRlciBsaW5rLXVwIHRpbWVvdXQgdmFsdWUNCj4gPiA+ID4gwqAgdGh1
bmRlcmJvbHQ6IERlY291cGxlIHRoZSB3YWl0aW5nIHRpbWUgb2YgVEJfUE9SVF9VTlBMVUdHRUQN
Cj4gPiA+ID4gYW5kDQo+ID4gPiA+IMKgwqDCoCBUQl9QT1JUX1VQDQo+ID4gPiA+IMKgIHRodW5k
ZXJib2x0OiBEcm9wIFdBUk5fT04oKSBpbiB0Yl9kaXNjb25uZWN0X3BjaSgpDQo+ID4gPiA+IA0K
PiA+ID4gPiBLb25yYWQgRHliY2lvICgxKToNCj4gPiA+ID4gwqAgdGh1bmRlcmJvbHQ6IE1ha2Ug
UENJZSBOSEkgc3VwcG9ydCBvcHQtaW4NCj4gPiA+IA0KPiA+ID4gVGhpcyBpcyBncmVhdCBtYXRl
cmlhbCBpbiBnZW5lcmFsLiBUaGVyZSB3ZXJlIHBvaW50cywgSSBzZW50DQo+ID4gPiByZXBseQ0K
PiA+ID4gZm9yIHRoZW0NCj4gPiA+IHNlcGFyYXRlbHkuDQo+ID4gPiANCj4gPiA+IEkgdGhpbmsg
dGhlIHBhdGNoIDEgYW5kIHRoZW4gdGhlIGxhc3QgMyBjYW4gYmUgdGFrZW4gYWxyZWFkeQ0KPiA+
ID4gdGhyb3VnaA0KPiA+ID4gbXkNCj4gPiA+IG5leHQgdHJlZSBhcyB0aGV5IHNob3VsZCBiZSBp
bmRlcGVuZGVudCBvbiB0aGUgcmVzdCBvZiB0aGUgc2VyaWVzDQo+ID4gPiBhbmQNCj4gPiA+IHNo
b3VsZCBiZSB1c2VmdWwgZm9yIG90aGVycy4gTGV0IG1lIGtub3cgd2hhdCB5b3UgdGhpbmsuDQo+
ID4gDQo+ID4gVGhhdCBzb3VuZHMgZ3JlYXQgdG8gbWUhIFBsZWFzZSBnbyBhaGVhZCBhbmQgdGFr
ZSBwYXRjaCAxIGFuZCB0aGUNCj4gPiBsYXN0DQo+ID4gMyBwYXRjaGVzIHRocm91Z2ggeW91ciBu
ZXh0IHRyZWUuDQo+IA0KPiBJIG5vdyBhcHBsaWVkIHBhdGNoZXMgMSwgMTIsIDEzIGFuZCAxNCB0
byBteSB0aHVuZGVyYm9sdC5naXQvbmV4dC4gSQ0KPiBkcm9wcGVkIGJvdGggRml4ZXMgdGFncy4g
VGhlIGZpcnN0IG9uZSBpcyBvbiBwcm9iZSBlcnJvciBwYXRoIHRoYXQgaXMNCj4gbm90IHNvbWV0
aGluZyByZWd1bGFyIHVzZXIgaXMgZXhwZWN0ZWQgdG8gZXhwZXJpZW5jZSwgYW5kIHRvIHRoZQ0K
PiBXQVJOX09OKCkgSSBkb24ndCB0aGluayBpdCBkZXNlcnZlcyBpdCBhdCBhbGwuDQpHb3QgaXQs
IFRoYW5rIHlvdSENCg0K

