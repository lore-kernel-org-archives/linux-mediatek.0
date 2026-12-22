Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A46606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 06:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K39G+V5x;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=PCuo9TzP;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=tbLvvZpM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tKyp0LMpsUTZR5OjAxaB39x+vW0+ULTTOcK/Sn+j/uc=; b=K39G+V5xFhg7e8O+cB3mZrHAUy
	BtKZuAOL9jYZCeZEtY3JeEHoChaICYl+TRRXB4sYVFOCR2R4mwnrdF89LDMM3r1RpWIAVYXJfTjnX
	KgU4Z5F1mZLcgHTMLfEmcJJ3UFaB43WS86/X04i3KDyhBE+c8m2bRe6L/k+ZSfp0fFaKTB0hX+h2k
	nnjCL18BS9EmxB2ucFsUJnmiKaNlw37gLQEmSvBwUhGK5VGOgmwuObJzgDH5NE1S7+U4zeoPM8Ikn
	wzUOkjVA40VM8T4+X1zw54kZpUu0jutNQab1HKq1Gl6E4sdSsEvcHHUfljszjzMXfEzGqxOaJmVwW
	3gta1lGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftMw-00000009pno-0lRx;
	Tue, 22 Dec 2026 06:29:06 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftMq-00000009plY-0pO6;
	Tue, 22 Dec 2026 06:29:05 +0000
X-UUID: f6ec3e44fdd011f1a170bf5142e12a73-20261221
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=tKyp0LMpsUTZR5OjAxaB39x+vW0+ULTTOcK/Sn+j/uc=;
	b=PCuo9TzPduIdT8jBpbS0aHXOjr04SI3tuuwOmeJX+2L0MWgCemQ1RJsGOxsK+5CJ94SyLm+SEG9TLFMPSK0rdHb5DDqSmDzhz4J438HMlnFI12TD7rhQ0ASYhkyH7AYBY0n8533+b4zagNpcJIl8sgmaidPNkbFDSXCj5+pruOs=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:27dc96a3-d1d0-4c86-8672-df8329f75ec4,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:7aa5d073-8b00-4446-81f5-1f5412a964d8,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f6ec3e44fdd011f1a170bf5142e12a73-20261221
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 939995090; Mon, 21 Dec 2026 23:28:56 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 14:28:53 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 22 Dec 2026 14:28:53 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BdkdaqtCHQCetLC3YfphKNG810nXuNbfIIUr9TIh2onMtQ70XB4UFAPrk870IuO1KKeREga7oYCNDDfxjYQSXNXFTCqGYAnFY+VAC9a6HPKzqOEQV3JOHKwbfvpRJ+JEjvUvoOtHuLFl3Br+V7fvM2PYLKUc+5s3bediwlj3qlq2kkYvkA1BSouj16tlOc3/U+M/ycLUpKcXdiqQ1UgAJdS7M+a7mYratbJFrXdRGOLTvcdexYHtEBCo2lOpBCKnfU61N0Yh6AnfMMpgBpjCldXt1F5KpF5QQN5Y7tIQWl4OumnlzSjC8JGDuJ7ptK59E2UrEKsFtrxmByBOuW2FFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tKyp0LMpsUTZR5OjAxaB39x+vW0+ULTTOcK/Sn+j/uc=;
 b=XvtYM4xPuhE/wqearW/ZV1x/u/uoc1Cn40B+aAT9DtK9iGOI8Q07zYkLlWSXbhXEYmllgtNejq/2hLMS2HoHFXCg97wc/N+SX/ycROlBQMjR+84H/VmBVk3/5syi4jcq/Hd46OyPx87JgxcvOPfo7otChXpEqA8TXq37JnE8ykbvCL7PzRDcbKRwkr2d5IPmvjx6B5AM2WFdzbrGy27ecCuZEsBgpmr8uJavWplvkMkG/Wsc127jZ4V/rWlwx2RuRKZEIGCY5FHj83/h9061GsiZpbIZeRym16jlVyJD357apL7tVr/YbJhnrlh7r1vSW+EVNbywuqb7IJeaSOkI0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tKyp0LMpsUTZR5OjAxaB39x+vW0+ULTTOcK/Sn+j/uc=;
 b=tbLvvZpMBKU52MPyu+ufIRoc3B4SOyIu4ekWcWeqVbQml0E74FD9jpL3Ehjb6MiFiIfD5fNrYCMXSq7E5/P11hzsc2yI8UgRRbuKTu4+atHpOsMKcWanGUWH8Qp77Yj9dKXf2hRQ3eKU5mlDj50esMwq0EqSzAFHFFSFfsmfKDY=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TY0PR03MB6882.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:28:50 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%4]) with mapi id 15.21.0731.005; Tue, 22 Dec 2026
 06:28:50 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "westeri@kernel.org" <westeri@kernel.org>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "AngeloGioacchino
 Del Regno" <angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v5 00/11] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Thread-Topic: [PATCH v5 00/11] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Thread-Index: AQHdjrcFrV4Cp2PlrU+EAEMrhAZFkrdonfqA
Date: Tue, 22 Dec 2026 06:28:50 +0000
Message-ID: <6f5d2da33b7e0b7e76bf42298e44c21318aafe59.camel@mediatek.com>
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
In-Reply-To: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TY0PR03MB6882:EE_
x-ms-publictraffictype: Email
client-request-id: 6ac04088-51d0-4a3c-bc87-8314edfb766c
request-id: 8f987478-0755-4d96-07dc-08df5ff4d7d5
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|10067099003|6133799003|261021121427099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|261022105027099003|261102123227099003|11063799006|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: B+030pieXvdAkpdmm1NQgOoDAFNl0DdLHO+UEZnnG9bL+leec6xUmRXkkHG6rd2wuTpLEM8ptZLrppt1A3b7o3/7DNtGbooTA2VaPK+2P2njzghH/lgimIE9mG4+z8J1u5iQFLh9/swTnQyYOkv0SZeWCrI6xCYc8VcqhvNRqWP/aA5YCr8sE/JsiU5WIqjDBxr7ApMeTiMqPhTV3unP+bCF4YB+HQKp2ZMLOX84LJbiL0RkMwvzW3LYq1tphZGi0HtDPYg0gWjYzL8+eBuQd6ZHRVk19KDqi50YGcFEmJ/nnItD8e6GWM5THI2BXwzqVH4gG6Oa5zLRsCQKBK2EYEbAz8+wm4nzWgmlhjdlhwONFqwa7+eO/3uIuTzqdJm2OEMK8uPuNaWfNG9r0OUfAm2g8FcJmvN4Ga8ovX/Wfq14jL2LdQ8mbnNV2NRjGGe6q75L6VsHh08K1T1CiU2FIyPBZC2ebfga5BYfDeGTrntEGC6yGXwlcVcdsvS3a82kMkbJPw4VBqEC4bE8yo2aAryi6oEWuSqnlFmKFBka1DTXBNNbftpxTMXMFMMWKaifwATyZ8GpaQPg/QLtzkY/Mwv4DP0cDI96xF70dp3oAGjsoYn0sjpmt/wHW5pFFG7WmNAr3o3h2U6J0SPM3lM8S7kQHcAKmHftnFSvXzRDoyU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(10067099003)(6133799003)(261021121427099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261022105027099003)(261102123227099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?anZkR1cwS3R3ZjJYclZFNDAyQzNaOUxlQjVNN2Q0WFlWd2k1TWtmYU04dFRH?=
 =?utf-8?B?V2hTaXdzbUJ6Nkx3MGY0aDB1Q3JqYWFmWDFXbUpXSXg0WHNtbVV0dUxJSlph?=
 =?utf-8?B?L01tQmltZ1hNZGErOE4vdkVya1ZnM1grWVhGUEE0d0RKSjRsMHhZZHdjTldm?=
 =?utf-8?B?M3piS3EzZXI3OHZPcjk0cmI4eXBPWVB6M2FtNjE0N2hHN2FGb1IvaXFmVlpH?=
 =?utf-8?B?WWFlVkEvNkVWbXhrN2xwNkxta1h2Z3VrOTZOditLbW9YNjZGcjBlRTV4YjRR?=
 =?utf-8?B?aWk3SVlhRllRd1hCQkNvSnRCT0t3RlViVDBXeDl3NXJ3cm8wUDVzMEt1VXNT?=
 =?utf-8?B?aHpYQUxsSWR3QitBM1dTRUtpaXkvZzJtbG1Qa2VQeDNYQjJKZXVpTlQvamdI?=
 =?utf-8?B?aUZtK3k0Q0Jkc2F4QXNrdnVzRTRtdExadEVEU3VqUjR1R095NHdwTE5kWjgv?=
 =?utf-8?B?VUJqOUJVajJ3VlA5WmxBMU83T2k3ZjZ2N0RmK3IrdkVnVjYwckxYVG1QOWNC?=
 =?utf-8?B?VWZuQXkxOERWTFdnaXNBTm9PZlIvMzl1d2JUUXkxVTAxK1M2MjVlLzZLRjJu?=
 =?utf-8?B?K1JLSkkxK3hDU05ESFZNL0k2WXRWMHorV2ZCSFloZGRWdzFlUG85WFJyV2NF?=
 =?utf-8?B?eHNGZWY1U1h4M25uUE5Qb1E4L0VNQ1R2aEVKUXBnQlZUejlMMklMZGpMaUJ3?=
 =?utf-8?B?NHp3M2NiYkdCVGtDMlUrRXl1VytDN1luTVIvOEtENXFTTjI5TlgyaysyRy92?=
 =?utf-8?B?eDRmaWtCb0hVSmFXVFUrYUdOUUNtUWxkRmowd3ppRWJiNU1rcmRhVlhweVU4?=
 =?utf-8?B?RUJ3K2RLRXArK0hCSFBVMHd3V1crZzM2V1FtblRKWndqd1laMEFEZlV2b3JL?=
 =?utf-8?B?c1FFU0dVSW5BWlIybE9BUnB2czdUSkFhcDgxQVhzaExaODJrOTYzclU1aHpo?=
 =?utf-8?B?Rnh0MGNiK3d1cWtwWk5HVU5LaTlES2I4VldRLzMyckl5b0tTV2thL0lhdU96?=
 =?utf-8?B?YWcvZFA4OGJOQUJEZ21xaVJ4LzBpcG14WTJyL3BudEVYZGk5TEd0NWJGUUtG?=
 =?utf-8?B?UVRWVlZKVG44NStFTmtXTEZMVDIvVm1PNnUvSnpFeTl1Zjl0OEtPN3B1Q0NZ?=
 =?utf-8?B?dHpUYXZNTkVmZjRCb2UyUHV4ekhGQTExSEdvM0xieFIyb3g1YkxvbU1GYWs2?=
 =?utf-8?B?a05WR0FHZHUrMGROMG96R1NjNzdISlFxbXpBRmNwZkhISm5JZ2owa0dNeXg0?=
 =?utf-8?B?a1dNS2FObGtlejdiVUxJdzYwdkRXNWtFdDBOTXNySEtFcHpPcHkxVSs3Nmha?=
 =?utf-8?B?L2szUGw4b08raFBZamlXNkdFVnQ5VTkzNTJ0dmpnUzZ0NFBlZVZidkEvSWpF?=
 =?utf-8?B?QzhJRzcxZm9pNGFnR1JrblFTT2Y1NDJidko3NmVyUVpyUXMveXhFZGhaRXZ3?=
 =?utf-8?B?Z0Z1UlZLT2NZbHpjOExpZU9nV0VETFlZYUp3NGNZQ0ZEZkUrUEROZVBMQ3M1?=
 =?utf-8?B?RXU1aDJXN2UyWk9nM01hZmxCeFZPWngvM3g2bng2SmYrK0Z2VjlheFBzSlN2?=
 =?utf-8?B?eHQyM0h1bUsrRXhrL09EWGE2VlNkNWRKbjNIZC83bHBDSVlBVVR5N01rWmFV?=
 =?utf-8?B?V3g2Q0xsRU9Idnp2aXlFdnNBK3JaalViTmFKOTFQeWJ2czJZMjBpb3UwaS9B?=
 =?utf-8?B?VVZFcGk1dVVTSXR2dmJKcjFVRXAzZjRGYWRndUJyZmlKc2NvUHNzOXZRU3Mz?=
 =?utf-8?B?KytmSkR3VVVNdklWd0wvcWNGeVpFR2dRU1FGUC9hTlRNdW5hYTlxb3EzWExn?=
 =?utf-8?B?bnZJQnl5YmRUZ3RGdmE4Y0x4SFdMdmM4Ym5lMDNpTXZRN2lsZjNoWng1NzZG?=
 =?utf-8?B?RDNGV0dSdjFwTitkSlY5OFVyUWIzRlk4ZWFUbmJydm9KOXZMdXRuTmlLL0VI?=
 =?utf-8?B?YXJQTkV1RXlxRkhlK3I5bjgyUkNOaStSa3Z2TjJpdDZSUk0yTEg4REM4RTZ0?=
 =?utf-8?B?NElSWTVKUWxRbC9CSmxKRlpUblZsclBYd1RTSzY1WFlkRjBaVTBpTDVvcGJF?=
 =?utf-8?B?S0MzRXc0Y2lPU2M0enl2Y3BYY0FDZElWTkRCVXJIbTNxRFU1UHZrbXVWZ0ZY?=
 =?utf-8?B?Slhoc251ZG1ZMzJSL2dkNWRWamFUVHdOc1ZwQ3Aya3c2S0ZFamxUQ0FVZjBu?=
 =?utf-8?B?ZEg1NTMyc3RLK1ZIYVU4TktJb0xsd1R1N3ZMWlhMdmxPQnNZcGZVZnhVNUs4?=
 =?utf-8?B?QlZtS2ZFUEpHUjFHRXJUeTVERkxMTGdRY1FLVHpvUzI1TXdEaFFObThwWmtU?=
 =?utf-8?B?MThYY3NDOWpzM3lsbFp6RENFd2hMWm1yVk1MZ0Iva2R6RGZlNFNuZUpIY3Zs?=
 =?utf-8?Q?6HijkmCLLPCljXLM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E0D50AE97A62F243A4802890FEB5D0FE@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: d3xjzsLppsXgFhyb7JfLgg4xtUYwlf4E3gGyKzFbciNRH+ZtyDqt8ydnCiX1CbIazn6tT5d4pVnI/S8VMGH8PLxwZARjuxARx6jAdDhI8fSjXfxQGrOskM33UIwA24WAKDRJLQ4deV5wIIeFwGChFOy0+hGu6geuK83sZkWTlVNIE+Kyrd8G8u51ARWOIbf28fs+0vQ11c93lmXAR29/p3iQ7+Xzfal8+wHsjfkyihMK0V8kmAK5mIPtX/ru+Yv0y5ew3Sp9dj5eNbv4+ZB1NNQKeHgu5NOaAf5Mxyo6rvvwbMoEvll2jEwubhXzfyeiO5sgtROYMNMBge4qqaZbJg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f987478-0755-4d96-07dc-08df5ff4d7d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:28:50.7238
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bMr0YbTbtynFvMcE3K08nVF5dzWJk4pA9lE8cL1yBDw+2RrutLFNlLCYd9NxDUSWdf9DbPAMMIHfeDJ0N7DFN3eSLzxvvbfTfc72Yh+5Eys=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR03MB6882
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_222900_244354_EEEC3F41 
X-CRM114-Status: GOOD (  12.29  )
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

aGksDQpPbiDkupQsIDIwMjYtMTItMTggYXQgMTQ6MTMgKzA4MDAsIENodW5mZW5nIFl1biB3cm90
ZToNCj4gSGlzdG9yaWNhbGx5LCB0aGUgVVNCNCAvIFRodW5kZXJib2x0IHN1YnN5c3RlbSBoYXMg
aGFkIGEgaGFyZA0KPiBkZXBlbmRlbmN5DQo+IG9uIFBDSSwgYnVuZGxpbmcgdGhlIGNvcmUgZnJh
bWV3b3JrLCB0aGUgUENJZS1hdHRhY2hlZCBOYXRpdmUgSG9zdA0KPiBJbnRlcmZhY2UgKE5ISSkg
ZHJpdmVyIChwY2kuYyksIGFuZCB0aGUgSW50ZWwgQ29ubmVjdGlvbiBNYW5hZ2VyDQo+IChpY20u
YykNCj4gaW50byBhIHNpbmdsZSBtb2R1bGUgKHRodW5kZXJib2x0LmtvKS4NCj4gLi4uDQo+IA0K
PiDCoGRyaXZlcnMvdGh1bmRlcmJvbHQvS2NvbmZpZ8KgwqDCoCB8wqAgMjIgKysrLQ0KPiDCoGRy
aXZlcnMvdGh1bmRlcmJvbHQvTWFrZWZpbGXCoMKgIHzCoCAxMCArLQ0KPiDCoGRyaXZlcnMvdGh1
bmRlcmJvbHQvY3RsLmPCoMKgwqDCoMKgIHzCoMKgIDcgKy0NCj4gwqBkcml2ZXJzL3RodW5kZXJi
b2x0L2RvbWFpbi5jwqDCoCB8wqAgMTYgKystDQo+IMKgZHJpdmVycy90aHVuZGVyYm9sdC9pY20u
Y8KgwqDCoMKgwqAgfCAxMTMgKysrKysrKysrKysrKysrKystLS0tDQo+IMKgZHJpdmVycy90aHVu
ZGVyYm9sdC9uaGkuY8KgwqDCoMKgwqAgfCAxNzcgKysrKysrKysrKysrKystLS0tLS0tLS0tLS0t
LS0tLQ0KPiAtLQ0KPiDCoGRyaXZlcnMvdGh1bmRlcmJvbHQvbmhpLmjCoMKgwqDCoMKgIHzCoCAz
NiArKy0tLS0tDQo+IMKgZHJpdmVycy90aHVuZGVyYm9sdC9wY2kuY8KgwqDCoMKgwqAgfCAxMjgg
KysrKysrKystLS0tLS0tLS0tLS0tLS0tDQo+IMKgZHJpdmVycy90aHVuZGVyYm9sdC9wbGF0Zm9y
bS5jIHwgMTU0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4gwqBkcml2ZXJzL3RodW5k
ZXJib2x0L3N3aXRjaC5jwqDCoCB8wqAgNTUgKysrKysrKysrLQ0KPiDCoGRyaXZlcnMvdGh1bmRl
cmJvbHQvdGIuaMKgwqDCoMKgwqDCoCB8wqAgMTkgKy0tLQ0KPiDCoGRyaXZlcnMvdGh1bmRlcmJv
bHQvdHVubmVsLmPCoMKgIHzCoMKgIDIgKw0KPiDCoGRyaXZlcnMvdGh1bmRlcmJvbHQveGRvbWFp
bi5jwqAgfMKgwqAgNiArKw0KPiDCoGluY2x1ZGUvbGludXgvdGh1bmRlcmJvbHQuaMKgwqDCoCB8
wqDCoCA4ICstDQo+IMKgMTQgZmlsZXMgY2hhbmdlZCwgNDg3IGluc2VydGlvbnMoKyksIDI2NiBk
ZWxldGlvbnMoLSkNCj4gwqBjcmVhdGUgbW9kZSAxMDA2NDQgZHJpdmVycy90aHVuZGVyYm9sdC9w
bGF0Zm9ybS5jDQo+IA0KSXQgbG9va3MgbGlrZSBzYXNoaWtvLWJvdCB3YXNuJ3QgdHJpZ2dlcmVk
IGJlY2F1c2UgdGhlIHNlcmllcyBmYWlsZWQgdG8NCmFwcGx5LiBJIHdpbGwgaW5jbHVkZSAtLWJh
c2UgaW4gdGhlIG5leHQgdmVyc2lvbi4NCg0KVGhhbmtzDQo=

