Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94D1606A321
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 02:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MxsviMZC;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Zzd30PLz;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=C3Rt3XX5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U6qOPNZPd4wqSvO7J2p9OFlGB82P8DMdoXwFGDy6mZ4=; b=MxsviMZCb/uR4mDnOPjzSrfoFU
	/CWkZvXYRQ3+X11U6XFN475fcmCVyl431B5eQBW4O+1gtOokJmq7rhDYQLp0IQeDZJ0MjE9UA0Fgc
	KpowT05vI6sKzzTQLnqrK+Be5zOU+qWzEtcyO+ODTnDpRRPAWfbvyWVQvt8GBfrO0DqwYlnyKsuWg
	th2m4IV5MqZvDUUzi/iwm7GkRv019cjvwG9Ow8nnxM1ouU3CBjWxOwQ5/8PB+dIiC7RQOpSUFkn9l
	ekzOloiS0c5Fc1cRYFzIWGMgU5TJSbsmv2UgAd7d5Vy0WmpN+l0hiUaobMbHHs3fMJ30RA7kZ77tH
	siKu1Rmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1D3-0000000FYb5-10gO;
	Thu, 17 Dec 2026 02:27:09 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1D0-0000000FYad-3UgH;
	Thu, 17 Dec 2026 02:27:08 +0000
X-UUID: 58d93ad0f9c111f1a170bf5142e12a73-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:To:From; bh=U6qOPNZPd4wqSvO7J2p9OFlGB82P8DMdoXwFGDy6mZ4=;
	b=Zzd30PLzj846oCpG3HmX3jK3uvsD8R1DxbPakyIM0Fm/ORtHS+4X+9wOjnjLL+jLnAI44BhsFkl3hRdL7OOlO0CUTw2Y9qoHxl7Jeev51juYeghSQNckWIDWAuY7WzR8waITcn5GX5wrsK3I/pwTIk4LMxLTqcpkdHACKC42pPQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:03ef605c-b95c-4bdd-bbb1-4ccaa4c80cdf,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:8425aa4a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:99|1,File:130|132|133,RT:0,Bulk:n
	il,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BR
	E:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 58d93ad0f9c111f1a170bf5142e12a73-20261216
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <echo.zhang@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1652325188; Wed, 16 Dec 2026 19:27:03 -0700
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 10:27:01 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 10:27:01 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KptyWJm/5OTSS88KIQ+Wk9S2hPTD5r6IHbMsEm98tzfVZlPuLMYHshaIS2bobqb0W+DOaL8aRYqCdhSOGz1w+bvCq3mY4sj070wSiwmP0mb38Lc+MGBeEpkM+WZDO7v4aLKxum49A9mPpf4ekENnCVVf8FKrL7DYIV+1E8aHJP2HCBVjxYrUyU76ugCxMMt5ycnIuPoXxYetPM0vlBtq5zZoUa0UXvW7Q/QRYLc0pJNjPa7PpLqDtiDZy8fA7uvZjzOwQAgyxWDb454i+sqHbwEz7mm7Yw8BIM9Wwl5o4WE+PoPfm1xUJIMAs32IVPkB731tqVisD/nBuQDf7rV30w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U6qOPNZPd4wqSvO7J2p9OFlGB82P8DMdoXwFGDy6mZ4=;
 b=UZX3jXfW7ZeBZx+SArY3NrXurBh5aob7WhwGEMYfmGq8HhZ5BYUqCt53uWdpG9A2sJTmHnfsvoH3b05o+m9JuPwLMnYkf8c8JdPAmp3UA5n4YbTqQHLKXoJ8u6x2PCwcVXgAme9ja5hhBDBz9Wt404ajwGQEbQ0gmsYZwse456cqOSrt1QHcG/gVwLE7dQ/Wc84QzMrErmSgbm8Rjj6HDyUe1JY7I4l5D3fqyMBHRcnT/npe76bNTHXyo30yMRUUSzfFpjZSr9Z273xFSm0hFqy2tyIhy8c18iyG5Yu8gTttlxJBGXJiUU9Enyjyi3qr3+4jy8LYCQ1YiqB0R3Ch8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U6qOPNZPd4wqSvO7J2p9OFlGB82P8DMdoXwFGDy6mZ4=;
 b=C3Rt3XX5Nkru4wFTZtnJhyZjkWkJmhWtZAUaI7pE+m7YAu/TV9tF7mZwbBzIJWdl0jAUB6FDLAJWGO8XHcJSWwMXDtOfyQPwIhDJsLWBIMNmfsj58RSOJrRLWsfZ+KUuH8KgM5KPXKP7m1RX5i5+qMN8KJrVfwj0V+JOMtlG7JA=
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com (2603:1096:400:480::6)
 by SE3PR03MB9942.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 02:26:55 +0000
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7]) by TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 02:26:55 +0000
From: =?utf-8?B?RWNobyBaaGFuZyAo5byg546JKQ==?= <Echo.Zhang@mediatek.com>
To: "robh@kernel.org" <robh@kernel.org>, "justinstitt@google.com"
	<justinstitt@google.com>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>,
	=?utf-8?B?TWluZy1GYW4gQ2hlbiAo6Zmz5piO5rGOKQ==?=
	<Ming-Fan.Chen@mediatek.com>, =?utf-8?B?S3lyaWUgV3UgKOWQtOaZlyk=?=
	<Kyrie.Wu@mediatek.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "nathan@kernel.org" <nathan@kernel.org>,
	"bmasney+clk@redhat.com" <bmasney+clk@redhat.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "jbrunet+clk@baylibre.com"
	<jbrunet+clk@baylibre.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"morbo@google.com" <morbo@google.com>, "ndesaulniers@google.com"
	<ndesaulniers@google.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "krzk@kernel.org" <krzk@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "sboyd@kernel.org" <sboyd@kernel.org>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>
Subject: Re: [PATCH 3/7] soc: mediatek: add MMDVFS core driver
Thread-Topic: [PATCH 3/7] soc: mediatek: add MMDVFS core driver
Thread-Index: AQHdfKJkhOmgRRZ+UUakL+DoW+9m/7c+nY4AgCIFVgA=
Date: Thu, 17 Dec 2026 02:26:55 +0000
Message-ID: <6dc6af90f518791046b122e47ef6c90233a0a0dc.camel@mediatek.com>
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
	 <20261125060037.649659-4-echo.zhang@mediatek.com>
	 <647d4527-dd99-4f1e-98ff-a6a5317560e6@kernel.org>
In-Reply-To: <647d4527-dd99-4f1e-98ff-a6a5317560e6@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: TYSPR03MB7823:EE_|SE3PR03MB9942:EE_
x-ms-publictraffictype: Email
client-request-id: 6c078f93-8b4a-4c9c-9fe2-6a250e665d47
request-id: 70d066c3-e3bf-404e-9d07-08df5be537e0
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|56012099006|11063799006|4143699003|6133799003|921020|18002099003|22082099003|261022075727099003|261028144727099003|261022113327099003|261022105027099003|261026130827099003|261022115727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261021130227099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: Wg5G5dmZ/bwfjgaUvKWI+p410DQzSnt6AK6LpDDP9tMcnhCQRnXKejMi6LXpI88ZfhGcf230lV86IUw+C3SWTMRl7cyxrp1T0OO+oQ8TKZXJbhHs79jscIqCW3KUnYhCmtjf85PULBUe3bXKhA/Y8hq0F7QwjzfeY/CtHoxo+R5rJF6zkekE468a12ISXFaL4VLH/47/yVHdqYI+r9FCcSxc/l9o/lIHJgiPrjv/l5v+LH0HgV5X4+HtxKYMWb6nc8VHNQdPikq+pUxQ30BUvbPP1RQJDcyxoA1Vc2Vgqv7JbMsshN0d3CT6kz7ywRSVZ6zXl6JG8w8dtnUSoAkebAPZAfQMPazqbP3fV/broYEIyDCNlNmE3kxYHtWaQqhM+Z9wNu8TG6sLN6OzjhrTw1VPdwZMjgCzT2P/MDuzcMO7u40MHNBtumwU7Lg5Rkjk57ofdcl2mHGsH+9xR1gXKNQj/PN4RF9nm90FHXAH2E8F5znmG8sVdmQnCLsZmmtSH0kJns7Dh7JiUNKiPUAb9wEP1xeiLheiKVvIYcVGYStMTrmh4nEVyQxJqPkARej9m8IEn6BeY1BrVJo3B2OIi/XEuaiuPXKF1Ck3BYEjazfI/e5nk1EKTiKP3JwwnWXCseFaQgRIuL1MvhBHPvSZvt4+BAkr+FX4Tj1NJcLkCCQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(921020)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026130827099003)(261022115727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261021130227099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cTVkcU1DYllaTzUxdTlLVXhkOE9taFcxL29YRnRXN0UzVXBKZXFEejhWZnk0?=
 =?utf-8?B?VUFoMUo5OGU5b2ZHRHZEN3NPZWlmdnNMMHhoSWdkMGVTMnRLQzJZcjhienp3?=
 =?utf-8?B?MWtVTjZ3VFRkRzE5SFZCam0yZ3Ntcm1LVCswM2VNNDVNSW5JS2tyWHpiUGhu?=
 =?utf-8?B?VUtIR1V1WnRDL1dsZ1JZdE9aUjZUZlAyMDlUZXZwanpOVXc1U0JkWTNaVWU2?=
 =?utf-8?B?TlRFTGNTeC9pcVZFMm0rSm5LMlVESVNNRnJXYlA0cnRtajRMZjFCZVR0MlI5?=
 =?utf-8?B?VEFkNU5TMnkzNDdFb3R1a3BXY0Q5b1J1QnpWbzBGMENxYUFsLy9ERGNhcUdq?=
 =?utf-8?B?akNta0s4MzNscFcvajVGak0zZ2JueTJUR2NhMWVEQ2J3Z2FVUEwrL2tPa0ZD?=
 =?utf-8?B?cGljeWZwQXhqam9jU0lNVTY5VklBTlVJajd5cmNXMXo4MTdOY2x4OHc3ZVJa?=
 =?utf-8?B?UklsdEZjK0UvZSt6a0FiQmJIWGk1N3RndldGSnlFOGNvK2NBLzkyZnU1S3gr?=
 =?utf-8?B?M2xTTjNWVFE0bVVwWmRvU2libFFHdTlTOEVRbDJkbEdrVkNTTnlNQmJCeGpP?=
 =?utf-8?B?cEtJQkxyM2drTklacWQ4TkxhVFBWWVc4RThJaVBpYnRreDNIYlNnc1pnTnlq?=
 =?utf-8?B?TXF4RjhIdjM2aExTKzRnWWRtdXpENEtScWxRdHhGN1JVR3RobWJiUVVqWmVy?=
 =?utf-8?B?WGc4OHAvNitnd3ZaRTc5b2tYSTFzM3A4eG5pcTZySVU3Qm9EOHIreVAwLzFQ?=
 =?utf-8?B?dFJzWjlpeVJjVTh0bjlpSUN0aGc5L3UrcXRnNGR4M2FZVGNLV0VIVDFZbUsy?=
 =?utf-8?B?UzZpdVRoZ2RIK1ZlTVArVzBhYWl6aFp2dUJkMnVZNFpwdzlvOHJJYU9TZU9n?=
 =?utf-8?B?c1dCSDZtaUZ1YzQ5VStDcUM3cFlha1puM1lmRC9ULyt1elpPbTFFejIvUFVM?=
 =?utf-8?B?V1lYWXRERGE1V09Qd1J2TTVRUFN5Ly9rVVJ1STFBdWlsallNQ0ZxMHFyVDVh?=
 =?utf-8?B?V3BPR3Z6WFJDS1crL2VrWWM0L0RESCtvbjducUZtQVNZSEx4VUVvTlk4Smc0?=
 =?utf-8?B?K0JmOVQrTGs1cXJvZi90VmJLRFdVYlFTaE91MnlZd2hKWVQvbHBqWlhhRkhs?=
 =?utf-8?B?bGlIcUxWZFM4MlpmOE16RXVVdTd5MThyUVFNOVh5bTNhZGxFM28rcGczTVpr?=
 =?utf-8?B?ZTZZWkJ4RzQ1TVpUaVRJcTZEdDJLZ0F6WTRJOFJZUSs3THAxSTVNQ1NnWVdo?=
 =?utf-8?B?S3BiNnRjQ01kL3NGaW9vblF4b3RJZXN2K2grR2hNV2NoYWRTREMxVDl2ck1p?=
 =?utf-8?B?VVhpbDRaS0trbmp3K3VJUVZhR2ZFcUJiQ2dlK081eENnc20xaHcwOVBLTzFT?=
 =?utf-8?B?TWNKZXplc1Z2L3dKOVkvd0oxUVZHYVY1S3F6QlJTa2dNc2VRaGlMV1VTUHFY?=
 =?utf-8?B?V1E0NG9PM3QvbG1Sb042UG82enlNV1F2TGUydWdmdndXVzBLOEpWaTBiWG81?=
 =?utf-8?B?OHAxMWhWODJKME9KM2VzYnRRNm5FNXJXaFlLWFlTdk1sY3BGMFJVOWpNOFB5?=
 =?utf-8?B?M3FOUDdEQ2NkTS9PU1ZpS1hCam9JdWFYcGNJYll4UURBZWRrcHB0OUFDVkNC?=
 =?utf-8?B?N0dPbGV0QTZkNjhlWWwxT1RZL0VKa3Jac1FWSzBNUTZUNHpXRWt4alJMaWZl?=
 =?utf-8?B?Nm0zdW9yWVJqdnd2MC91dk1GM2U0Mloxb002ZGNDUXY2NkhxdUhMVWNWTTBw?=
 =?utf-8?B?ZWRZSnczbWNvK2ltWUYvbGl5VXNvUDdFSjJ6bXVodkhwR01Pb0VzN2E3VDR0?=
 =?utf-8?B?emhpM29vbGlCaXRFTGdpbUpRbnRDNEpTMmdBaVNGRmhBZGRMNnVwOXFGNDhC?=
 =?utf-8?B?bnRaT1g5bWtKSzdXUEZEUW9zQU93VUFZejU5UWRiR2l4MCt1ck4yUk0zazlj?=
 =?utf-8?B?RU9yT3VIM2hDaHAxeUJnbzJlU2xHN1p0UkQ2cHMyUlpNU0hSMi9RaVZTWnQw?=
 =?utf-8?B?MC9oRG9rQWNSbUN5MWpTMU5nVVBhaVdpMDhNZ0ZkWVc2eU1Ea3RneEU2cDMx?=
 =?utf-8?B?SStBb0t2QzB3UVRFcTUrNnBwZ3cyWitaQzA4blpBUmJhVERremgrMStNOVJU?=
 =?utf-8?B?UERwdFFzRXNCTy9RMkJvNjNsV241NS9PcUZzcTl3d08weGUwOGdTVmEwc2k5?=
 =?utf-8?B?REJ0RExKOVkxTmtXMkhJRFJIVWZ4MGYwak1MWloxMHlWbnFUMzBsbFhoM1ph?=
 =?utf-8?B?eWZISWFkUVpaemxkN2RQRGl1bzk2dWphNXNJdUdtVk04QlhDYXEyTkVRdnEr?=
 =?utf-8?B?dnY4L0wrR3M3OWtiU253a0IzQmdCSmtlYWxIVHZwOWpqczlvMkV4dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <31056D0FF5A9834F8BAD9ED43680172F@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ByqFACNHZXxjdlL4addScKCAlbu/feD6ReuZczdoL9b5DhOeohOHrS5pP2UG4eWW96ULtSAcKKfNQeSp9Fl82Bl1z3npx0VwUbvuIqSAQiSxp++0/vFVM+jXI5cLs/kpCrykyrEaJfeMdr0nLT0mGXp5ongh0JVO+S7ckpNs8qj6H47dSPvKBlyu9gndcI4hPaftkFkJvj71StcpISw1bbOk7a1XA/ML//DgkIQVzKwp8S3ZV0prUdUkaxFC2X+Meb6XHaUqTNh6FQSAVk/npBE/bR+Lni8O/Y+1g7NxfGtFTEuusLgByEIeXM49HUM3zXJuA/nb6CNUx+nZve4EDw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB7823.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70d066c3-e3bf-404e-9d07-08df5be537e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 02:26:55.2818
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qKFh3JjzmBLaMt4POA49TSkrFHUQd23PyAea3K7WzNnT7VA1OWH8mDtv/qP5HuxVIbMMW3kbqB2Go4hh1x1Dyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR03MB9942
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_182706_896374_3D205C01 
X-CRM114-Status: GOOD (  21.79  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24g5LiJLCAyMDI2LTExLTI1IGF0IDExOjU0ICswMTAwLCBLcnp5c3p0b2YgS296bG93c2tpIHdy
b3RlOg0KPiBPbiAyNS8xMS8yMDI2IDA3OjAwLCBFY2hvIFpoYW5nIHdyb3RlOg0KPiA+IEFkZCB0
aGUgY29tbW9uIE1lZGlhVGVrIE1NRFZGUyBkcml2ZXIgZnJhbWV3b3JrLg0KPiA+IA0KPiA+IFRo
ZSBjb3JlIGRyaXZlciBoYW5kbGVzIGRldmljZSBwcm9iaW5nLCBTb0MgZGF0YSBzZWxlY3Rpb24s
IGNsb2NrDQo+ID4gcHJvdmlkZXINCj4gPiByZWdpc3RyYXRpb24sIHBvd2VyLW1hbmFnZW1lbnQg
bm90aWZpY2F0aW9uLCBhbmQgZGlzcGF0Y2ggdG8gdGhlDQo+ID4gbWljcm9wcm9jZXNzb3IgdHJh
bnNwb3J0IHVzZWQgZm9yIHJ1bnRpbWUgcGVyZm9ybWFuY2Ugdm90aW5nLg0KPiANCj4gSSBkb24n
dCBnZXQgd2h5IERWRlMgZHJpdmVyIGlzIGEgc29jIGRyaXZlci4gVGhpcyBzaG91bGQgdXNlIHBy
b3Blcg0KPiBMaW51eCBzdWJzeXN0ZW1zIGFuZCBiZSBwbGFjZWQgdGhlcmUuDQo+IA0KPiA+IA0K
PiA+IFNpZ25lZC1vZmYtYnk6IEVjaG8gWmhhbmcgPGVjaG8uemhhbmdAbWVkaWF0ZWsuY29tPg0K
PiA+IC0tLQ0KPiA+IMKgZHJpdmVycy9zb2MvbWVkaWF0ZWsvS2NvbmZpZ8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDE5ICsNCj4gPiDCoGRyaXZlcnMvc29jL21lZGlhdGVr
L01ha2VmaWxlwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqAgMSArDQo+ID4g
wqBkcml2ZXJzL3NvYy9tZWRpYXRlay9tbWR2ZnMvTWFrZWZpbGXCoMKgwqDCoMKgwqDCoMKgwqAg
fMKgwqAgNiArDQo+ID4gwqBkcml2ZXJzL3NvYy9tZWRpYXRlay9tbWR2ZnMvbW1kdmZzLWNsay5j
wqDCoMKgwqDCoCB8IDQ2MiArKysrKysrKysrKysrKw0KPiA+IMKgZHJpdmVycy9zb2MvbWVkaWF0
ZWsvbW1kdmZzL21tZHZmcy1jb3JlLmPCoMKgwqDCoCB8IDU4MQ0KPiA+ICsrKysrKysrKysrKysr
KysrKw0KPiA+IMKgZHJpdmVycy9zb2MvbWVkaWF0ZWsvbW1kdmZzL21tZHZmcy1pbnRlcm5hbC5o
IHwgMzA1ICsrKysrKysrKw0KPiA+IMKgaW5jbHVkZS9zb2MvbWVkaWF0ZWsvbW1kdmZzLmjCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgNzIgKysrDQo+ID4gwqA3IGZpbGVzIGNo
YW5nZWQsIDE0NDYgaW5zZXJ0aW9ucygrKQ0KPiA+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IGRyaXZl
cnMvc29jL21lZGlhdGVrL21tZHZmcy9NYWtlZmlsZQ0KPiA+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0
IGRyaXZlcnMvc29jL21lZGlhdGVrL21tZHZmcy9tbWR2ZnMtY2xrLmMNCj4gPiDCoGNyZWF0ZSBt
b2RlIDEwMDY0NCBkcml2ZXJzL3NvYy9tZWRpYXRlay9tbWR2ZnMvbW1kdmZzLWNvcmUuYw0KPiA+
IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IGRyaXZlcnMvc29jL21lZGlhdGVrL21tZHZmcy9tbWR2ZnMt
aW50ZXJuYWwuaA0KPiA+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvc29jL21lZGlhdGVr
L21tZHZmcy5oDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvc29jL21lZGlhdGVrL0tj
b25maWcNCj4gPiBiL2RyaXZlcnMvc29jL21lZGlhdGVrL0tjb25maWcNCj4gPiBpbmRleCBkNzI5
Mzk3N2YwNmUuLmJiMjczYTQ0NjFmMCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3NvYy9tZWRp
YXRlay9LY29uZmlnDQo+ID4gKysrIGIvZHJpdmVycy9zb2MvbWVkaWF0ZWsvS2NvbmZpZw0KPiA+
IEBAIC02MCw2ICs2MCwyNSBAQCBjb25maWcgTVRLX1JFR1VMQVRPUl9DT1VQTEVSDQo+ID4gwqAJ
ZGVmYXVsdCBBUkNIX01FRElBVEVLDQo+ID4gwqAJZGVwZW5kcyBvbiBSRUdVTEFUT1INCj4gPiDC
oA0KPiA+ICtjb25maWcgTVRLX01NRFZGUw0KPiA+ICsJdHJpc3RhdGUgIk1lZGlhVGVrIE1NRFZG
UyBzdXBwb3J0Ig0KPiA+ICsJZGVwZW5kcyBvbiBBUkNIX01FRElBVEVLIHx8IENPTVBJTEVfVEVT
VA0KPiA+ICsJZGVwZW5kcyBvbiBNVEtfVkNQX1JQUk9DDQo+IA0KPiBEb2VzIG5vdCBleGlzdC4N
Cj4gDQo+ID4gKwloZWxwDQo+ID4gKwnCoCBTYXkgeWVzIGhlcmUgdG8gYWRkIHN1cHBvcnQgZm9y
IHRoZSBNZWRpYVRlayBNdWx0aW1lZGlhDQo+ID4gRHluYW1pYw0KPiA+ICsJwqAgVm9sdGFnZSBh
bmQgRnJlcXVlbmN5IFNjYWxpbmcgY29udHJvbGxlci4gVGhlIGNvbnRyb2xsZXINCj4gPiBwcm92
aWRlcw0KPiA+ICsJwqAgdmlydHVhbCBjbG9ja3MgZm9yIG11bHRpbWVkaWEgaGFyZHdhcmUgYmxv
Y2tzIGFuZA0KPiA+IGNvb3JkaW5hdGVzDQo+ID4gKwnCoCBwZXJmb3JtYW5jZSB2b3RlcyB3aXRo
IHBsYXRmb3JtIHZvbHRhZ2UgcmVzb3VyY2VzLg0KPiA+ICsNCj4gDQo+IC4uLg0KPiANCj4gPiAr
LyogTG9nZ2luZyBtYWNyb3MgKi8NCj4gPiArI2RlZmluZSBtbWR2ZnNfZGJnKGRldiwgZm10LCBh
cmdzLi4uKSBcDQo+ID4gKwlkZXZfZGJnKGRldiwgIlttbWR2ZnNdICIgZm10LCAjI2FyZ3MpDQo+
ID4gKyNkZWZpbmUgbW1kdmZzX2luZm8oZGV2LCBmbXQsIGFyZ3MuLi4pIFwNCj4gPiArCWRldl9p
bmZvKGRldiwgIlttbWR2ZnNdICIgZm10LCAjI2FyZ3MpDQo+ID4gKyNkZWZpbmUgbW1kdmZzX3dh
cm4oZGV2LCBmbXQsIGFyZ3MuLi4pIFwNCj4gPiArCWRldl93YXJuKGRldiwgIlttbWR2ZnNdICIg
Zm10LCAjI2FyZ3MpDQo+ID4gKyNkZWZpbmUgbW1kdmZzX2VycihkZXYsIGZtdCwgYXJncy4uLikg
XA0KPiA+ICsJZGV2X2VycihkZXYsICJbbW1kdmZzXSAiIGZtdCwgIyNhcmdzKQ0KPiA+ICsNCj4g
DQo+IE5vLCBkbyBub3QgcmVpbXBsZW1lbnQgc3RhbmRhcmQgTGludXgga2VybmVsIEFQSXMvZnJh
bWV3b3Jrcy4NCj4gDQo+IFRoaXMgYXBwbGllcyBFVkVSWVdIRVJFIGhlcmUuDQo+IA0KPiANCj4g
DQo+IEJlc3QgcmVnYXJkcywNCj4gS3J6eXN6dG9mDQoNCkhpIEtyenlzenRvZiwNCg0KVGhhbmsg
eW91IGZvciB0aGUgcmV2aWV3Lg0KDQpNTURWRlMgY29vcmRpbmF0ZXMgbXVsdGltZWRpYSBmcmVx
dWVuY3kgcmVxdWlyZW1lbnRzLCBhZ2dyZWdhdGVzDQpyZXF1ZXN0cyBmb3Igc2hhcmVkIGhhcmR3
YXJlIHZvdGluZyBjaGFubmVscywgYW5kIGhhbmRsZXMgdGhlDQpWQ1AvTU1VUCBmaXJtd2FyZSBp
bml0aWFsaXphdGlvbiBhbmQgY29tbXVuaWNhdGlvbiByZXF1aXJlZCBieQ0KdGhlIHZvdGluZyBw
YXRoLiBUaGlzIGNvb3JkaW5hdGlvbiBtb3RpdmF0ZWQgdGhlIGluaXRpYWwgcGxhY2VtZW50DQp1
bmRlciBkcml2ZXJzL3NvYy8uDQoNCkhvd2V2ZXIsIHdlIHVuZGVyc3RhbmQgdGhhdCBmcmVxdWVu
Y3kgc2NhbGluZyBpcyBhbHJlYWR5IHN1cHBvcnRlZA0KYnkgQ0NGLCBhbmQgdGhlIGFkZGl0aW9u
YWwgZmlybXdhcmUgY29vcmRpbmF0aW9uIGRvZXMgbm90IGJ5IGl0c2VsZg0KanVzdGlmeSB0aGF0
IHBsYWNlbWVudC4gV2Ugd2lsbCByZXZpZXcgdGhlIHN1YnN5c3RlbSBwbGFjZW1lbnQgYW5kDQpy
ZXdvcmsgdGhlIGxheWVyaW5nIGluIHYyLCB3aGlsZSByZXRhaW5pbmcgdGhlIENDRiBjb25zdW1l
ciBpbnRlcmZhY2UNCmFuZCB1c2luZyB0aGUgcHVibGljIFZDUCBBUElzIGZvciBmaXJtd2FyZSBj
b21tdW5pY2F0aW9uLg0KDQpXZSB3aWxsIHJlbW92ZSB0aGUgbG9nZ2luZyB3cmFwcGVycyBhbmQg
cmV2aWV3IHRoZSBzYW1lIHBhdHRlcm4NCnRocm91Z2hvdXQgdGhlIHNlcmllcy4NCg0KVGhlIHNl
cmllcyBkZXBlbmRzIG9uIFhpYW5nemhpIFRhbmcncyBWQ1AgcmVtb3RlcHJvYyBzZXJpZXM6DQpo
dHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYwNDI3MTExNDQ2LjIyOTU1LTEteGlhbmd6aGku
dGFuZ0BtZWRpYXRlay5jb20NCg0KV2Ugd2lsbCB2ZXJpZnkgdGhlIEtjb25maWcgZGVwZW5kZW5j
eSBhZ2FpbnN0IHRoYXQgcHJlcmVxdWlzaXRlIGFuZA0KbWFrZSB0aGUgcmVxdWlyZWQgYnVpbGQg
YmFzZWxpbmUgZXhwbGljaXQgaW4gdjIuDQoNCkJlc3QgcmVnYXJkcywNCkVjaG8NCg==

