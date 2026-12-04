Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2523606A33C
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 08:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gw3d/bQj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YYm1mYjS;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MCvzm1Vl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rI/sbJOIqkkSG5JmatNrFm9Fy6a04rclf0NJpOlzZcc=; b=Gw3d/bQjk5ElFtdooIhhKTw/eC
	2SFzn+8m9vq7Hz7nAe/OLk2thlMlDa4eQEHzjzp8UWhVFZUzTjaPefpbbSTuo0X8gB3aodtJr+jmS
	VAnGHxX3M5msshq3Qo7Ib91ketE4G60y8e5pDogpxoUd43rZqnzO0S8TYd5jLYiporSW7LNx5ai1+
	2ndY5lhdq/NuQOtmYCAkaX3feLGQznS4NKkLfg5jhEyLcpvaUSSWXkvpNfAm5AeAYLi2pe/BY07ez
	Ucv8XRGsuEw+u8GQM3YMeD5RlTmuWP5KTJEq9k2a2AFakqZxnCkQMn3CTLApwL/6qtd1gLTc9FLDW
	9Gx2BGhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOmv-0000000HAby-1lKE;
	Fri, 04 Dec 2026 08:37:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOm3-0000000H9tf-1VaN;
	Fri, 04 Dec 2026 08:36:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=rI/sbJOIqkkSG5JmatNrFm9Fy6a04rclf0NJpOlzZcc=; b=YYm1mYjSYavC2FPEIBItL6QbMx
	UNohAotxDIN0EU9avdG/WI86BkeIEQ3F4a6BtAByxyZSVJZOCbLmAXzf/tiDBaXkk0YpP+oHDiaUo
	GpQzyv2eC8Zx+98jtvBkJ8jXTHNczaTZ2RzdI48Bi2k4vLifQisRv5785Ka5cHaXGCKGpV8Pq7gOh
	Vm0eoaXdCzgnb41p4nSnXuoD0OEwVcHYSMDvlKwHRuQvP7X5pL0PSdGvhv2BpHFSAc2kz+1oQJ2ii
	psnl0AQMG/wxo/mqcGqRyOGh88kiensh4PZU95KjIQzQ4sBGnwAtgDzcc9WHy8ySsqYHl2DM3mGsz
	/9GJ3wGA==;
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOm0-0000000EAc4-30vv;
	Fri, 04 Dec 2026 08:36:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8C/m7+gmBxteZnUbDfHieFAp/T+WsC9GWFQkAi1zurpSlI0MR+t533q1MSdJyq1Gn5odL26/sTqZIeJt2Uau2HlOG7fiHSCCHhYb69nADD07QIVpUMacuejiKkwVDVncKSlc66uNkR5ZbDJQzU6EQVtRCrCzCwN6eRGsp+eo2WgWxjeVppjPO3EcH3+PvM4qlQzS9BHKvfBrVab6iQdwWkE1bELMO6glJZaPvcf09BGv3ElVGB39C+U2Yrby3NJT0o6jP5MwHxYaLFCEhMUwzlG9nK53DMb8vJvgEMeIG4LW86DtFFglgSsId2qpq2TLCy9Q1SulGysrdkCZlQYUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rI/sbJOIqkkSG5JmatNrFm9Fy6a04rclf0NJpOlzZcc=;
 b=jNSs/eMzuLNEVira3DLvc5hInQCDUiTw3ZRNA8UK2e7XlyxR7N85XAzeHdCZ6FXApe/IbRqz6FHHD9OYKTzOTas7p3UwEzI/iHWtwnrqJ9htO3VfgeO5llgcHxrm9m6bbJUMSrBxQFmWQnoz/165MU3zDO4KxlgIb7L/opcrRcX3irlVpV2zxtnqUyVXaouXYKJIPXRpnP/APXafO85n9I8kk6mN2uVxW5RZWkZC8J4AVv7BWQ3ipPUn6LyC9ttoIhlicZw9zhfOigBc0n4x11qJPgRrMmBQxV3Gf5bZEL75FGldTri8ATuMvnQ0y0+VMBR2HF6r7giNVRsB7xS2iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rI/sbJOIqkkSG5JmatNrFm9Fy6a04rclf0NJpOlzZcc=;
 b=MCvzm1VlamCybEs4LzHAVT2gPA1iLvKLXo6r+2bmSFPlfKsNKm6r1tN38+Mp6HgpGhKW9bhKann437640/cH9OtSTTHlQ06lDgycMS1TXfUPHNKnqHSvPSya/FkTxBJ6GhvjJAVmOXBqav+BM9S4N1D5UrcPgBH7xUQn5XPm2DEgt4j0oS7OXOjrwyhFFkpR1wFLezFjKKaI0tMGRkk0zhtUeYC8CW6L6gC+WxLHRj1YRw/l21PDJFotQcuIHltVvw0MyKZaSFOb/OmxYIL3c2XkB4gL/8Z4AaKFPZrdCY2dgJsKrThV+x2eE5Q6LlBFwXDkpxoG6WR1OWOwFqH9XQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by AM8PR04MB7859.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:36:02 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:36:02 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:19 +0100
Subject: [PATCH v12 10/14] ufs: pltfrm: Add a flags argument to
 ufshcd_pltfrm_init()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-10-4cf32fc871a0@oss.nxp.com>
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
In-Reply-To: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Stanley Jhu <chu.stanley@gmail.com>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 imx@lists.linux.dev, devicetree@vger.kernel.org, 
 Larisa Grigore <larisa.grigore@oss.nxp.com>, eballetb@redhat.com, 
 aruizrui@redhat.com, echanude@redhat.com, clizzi@redhat.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373342; l=7753;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=uqwIomSzy0PEvlFV96Px59Ss9lbqTn7kBdME7ujSvaY=;
 b=FfUd1XqG/BlvuC2mUvpqWv+B4OoY0hzfLIGtUH9HnZVuQ37rcfH7hu4eQi6jnqERRW1DppRsP
 aTusvHtA/aAB8ektBzD21P7lzzkJAuT3m95IkRTn4rBERhK40vMFaRf
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0069.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::9) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|AM8PR04MB7859:EE_
X-MS-PublicTrafficType: Email
client-request-id: dd8d5b8e-cc0f-4051-9471-29b9ab1ccd2c
request-id: 2f14565a-a455-4ea9-8f21-08df51e1a14e
X-MS-Office365-Filtering-Correlation-Id: 2f14565a-a455-4ea9-8f21-08df51e1a14e
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|19092799006|1800799024|18002099003|22082099003|921020|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261102123227099003|261102130727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 4XgD0WSkNAIYCFpzguaFEy1WG3SHZWP/PbU5Rqpi/C6G3okZEV2fhqbQ6R7kiUL9pzVMjcx7+Xeycro//HlJzbAnB9NydIg8frCiqEsgLYtFxM7NuxFGkbe+2GcheuivP62a6nPpK8PUBxlnO8mZxdwTbkJAxmBQBpay1wgtXwf9nzTHXMWrcKXlBHPzrZoA+FJ/W744BEGIoApnad/Vq0UZVWKSt9HDsjb2cEdRm/14WLwoGGdZE8Z04gK+nqTsmqdyfyo8VVzm+HkHEjnLKF0Ac4AyCK5uNaRthPvkmVBJsrQFV3CQFmHoVepzUZpJd4/ckp8uH3fp7DVHizr0MkCqbhwxAuQQ0WC1Qw/mmXavo8Lj3AlSB+UJFRe3sOhJ8p19HJbOf4L1dOpfHdoyMxBsYHsDPXWsHxwLTnFMz6dBc8P/fv+hhEUySQXjUJp4Ois+mWL6HKdQ5phCsNAB1e74ZdFVPv9b2OrFZ2A6gBQi8g/5qhUMInPDSet1yKBwmKXN3TUFieoof1u4s+19sMyTzyZy/Kx3zZ3zH0dKgAHysholqnTjZWBZ1NUeOGROXRYw0DXiY8ZYuV+ZVdG+2qYENDujQ2sP+shDhMZQc6q5GVz+ImhMTMCi+c1OBwZO1BSrvPtTRw4C7dvhfRa41MkNJ1eF9KMXeRPlMSSUQzpZQw7wUfa62ywpudWft9JgmBVNXGqJwfLSR1ixaHVzPw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(19092799006)(1800799024)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261102123227099003)(261102130727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U1J3eDVmLzQ3TjBKRkIwem5hQTMvbmJrV0x4aUhFZWE1TFZUTTJMd3Z1THhr?=
 =?utf-8?B?VWI4Q2Z5bTJIN043Z0tkTTVXdTdBOEI1S09aNXphSlZXQUxlZEtPTlBOMWll?=
 =?utf-8?B?SlorcGpOU3VkUFkzZzFQTVVoWDh1VzV3NUV5bVdSRGczOGhNempnWnZpZk5O?=
 =?utf-8?B?VXNIclo4cXFpSWh4YUZHdUdzWXR6U3pveEl6dlhZZnozTVo2UDFGdVY1dEJK?=
 =?utf-8?B?RXRaZUVtbnZKTXhLZXVmRWZueU1vMEQzSXl1Y2h1bFQ3ZWEzdGl3Y3NJcmZN?=
 =?utf-8?B?RUVraWYzemlIWmVHWEVLUkJJRXZ0Ly9DWW5FaVFzdHg2RTk5eDI1aFVkcjh1?=
 =?utf-8?B?QWxQQXd5Y0xrbFc1VUpzMzlpZTBzVGhjY2JURFpLSTlzbzBqdXc3YmpxVzNQ?=
 =?utf-8?B?b1UvcXlsaXdFOTFKRlBFdWIxc1FkQS9GMXRNNE5LMjFBcFBEamg2ckdYbDI0?=
 =?utf-8?B?RDV2aHRnYzJDUDVEd3BoZVNXbTczQ0UrTTZZUXhSRi92V2RFV3NXTDZOc1oz?=
 =?utf-8?B?T1FRZzhGbisrdENyeE9TZTVZQnB4Rjc2Z2luSi9FWkZleFByanV6aDNPYW9n?=
 =?utf-8?B?ODlFRHh1K3U5NkREclB1RENNenp3eUNlZjlmUitndGo1dUtBc1F3bCtrMzlI?=
 =?utf-8?B?WTFZN05lZHFuWHJnd2FhTmx5blpNam9RWWpEaG9oY0ZlQzU2M240R0x1WExG?=
 =?utf-8?B?L1pMT1NxT0RMNXMwMHVpT2h3ZmNRMjVWY1ZhQ3N6OG5EaXV2M1gyYjE5WWo2?=
 =?utf-8?B?UGR3Y0h4bEpucGRJYlJMV1JtOGlwMUNiUFBLRkVCalZWa2ZBemEvS25GUjA1?=
 =?utf-8?B?NXF1SUxTTWluMUhqc3BZOThnaXp5VFBCSHNCc1I5ZFhjZzM0aFNwUXBmVkxz?=
 =?utf-8?B?bFVLRS9UWlZCbmhZTnROMHU2OS9sSzNXbkg5SWlrV3M0dDBYRWtMVEltc1lO?=
 =?utf-8?B?Um5jcWFBR2dRaUJtQUxxQSthaC9ENjc0eFRVRVlqSmtMcDhHcWRRL3hsSlNW?=
 =?utf-8?B?M083SnJaTlIxUHhpWUNibnpkSlRLcndCRlFTYThOMDZoWXN3VnRiTkJvbVlz?=
 =?utf-8?B?dFA3L1NKNTBNTi9ISkxza0tVMzFCVDFBKzlHSFAxYWxiUUNYSkJCYmltVXBY?=
 =?utf-8?B?UEE0UmR3bUh4b1ppTTd2bjRvdlcrb3hRRDYzMnJ3dVY2T3c5eWxyUUdjMzBw?=
 =?utf-8?B?VEtSREpZUmVDTnZaVGtWbGdtQVJpcGFLaVVGK0JRM2tmSzBQaGltRFVOTisw?=
 =?utf-8?B?UWNTd0doWlNuSHZtZ0lOZ3RsenpOK3RUajFQbGNGTGRlVDVNUE9BUFQwSWRh?=
 =?utf-8?B?aHZUZlJqd1RUQzFQU1JhNGk2Y3hEUGxMMHo2cHlTSE5tZFlrY2k3cUdCL0E4?=
 =?utf-8?B?UEVTN2htZ2RIcVdsOGdmSVF5NmFMZHVTWWNVRDdRSjZ1cTYvZlVHdjIwN0VD?=
 =?utf-8?B?emUyQ0NBMUNFVTRDRkNzTnNpYUJrSi94cWJ3ajB1Zm9aMjErSHhNYzI1NDZl?=
 =?utf-8?B?cDFxS2hsdXBHYUhHY2JDbDFBcDZjTm5RTVBNbnZPREpWNUgvdmluWFJmbitx?=
 =?utf-8?B?cjczL25oRzdHdEZGSjRDb0xYSkdpU2tCVlB3Q0dDN3VQRDRsWS9XcDZ4VU9Y?=
 =?utf-8?B?OU5maFRyMmZxWENjcnIzSVVXWCtnNm5xemNYZy9MRmdlMm96RzVDQVZJdmUy?=
 =?utf-8?B?M0VXZ0o0TFY2UlJCWXhhelJtZHJqT3VVRmtPYWxYTkdSTDdqckRySVVEelZN?=
 =?utf-8?B?RnlMQ3lLU2lKcHNBRDFXVkoyOUhDZWNLMFlnRHI1UWJ6M1BWeUttNEhVb21Y?=
 =?utf-8?B?b2V0REEzamd0Z3hkNFhoaW5uQzhFV3Bsa1pYemEvTnlxQW1OZ244bHZOcVdF?=
 =?utf-8?B?TnU3WHpRKzljdjBWUnhKTE1HSVVIUTNXRzdlb1hxclJnbkpWaWh0aVdia0sw?=
 =?utf-8?B?UDZVV2NiQStjblV5T1VFTnIyZEV4TmxFSlY5QXRyc0RXRUFSWDc4Ulk5RTZa?=
 =?utf-8?B?ZkNGTE9FSTNHNGlScW1NdFlHWFNUWXBSR1FnWlMxdW5ZUGd2c3h3anZaL25x?=
 =?utf-8?B?V1doVTR6SjZqS2NtZHRhV2FWT3c1TkE0VE1WOVRDbkpJcS96ZFcwMkFEVUVi?=
 =?utf-8?B?ckZhRHcrdnN1a2tKaG1oR2JEdDFsOUdNdTFYc01jb1p2MHVuQURWWkRjdlBK?=
 =?utf-8?B?dUdyalBGdjRUR2VZOHpIZWp3b2pIZ293Q20zVUlTeWVaZE5DMzJmQ1dJd0Vm?=
 =?utf-8?B?UnNVaGZxUzF0U3gwMFl4WkRzR0ZKYlQ1ejVzdWpVeDdTUlJFS2lIWmNubVB5?=
 =?utf-8?B?UGFXRjZPb3NJQzRpRnNlTTRWM3p2MWpqSWo0dXczRWJUWi9pZVhwVS9qcVhh?=
 =?utf-8?Q?POiOBSRgX9sbkcNI=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f14565a-a455-4ea9-8f21-08df51e1a14e
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:36:02.6660
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ua+Gc2gnK6DRrxAypGPFY65sK/htcQqox7IvyzcWvB3T+hpEl6gXfX4MbqiP8gk5ob7tI94a84mJO/1pRzj9rg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7859
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083608_686971_24A88467 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: 1.9 (+)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a flags argument to ufshcd_pltfrm_init() so that glue drivers can
request optional behavior from the common platform code without
affecting the other users of the helper.

No flags are defined yet, so all callers pass 0. No functional change.

Assisted-by: LLM
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/cdns-pltfrm.c        | 2 +-
 drivers/ufs/host/tc-dwc-g210-pltfrm.c | 2 +-
 drivers/ufs/host/ufs-amd-versal2.c    | 2 +-
 drivers/ufs/host/ufs-exynos.c         | 2 +-
 drivers/ufs/host/ufs-hisi.c           | 2 +-
 drivers/ufs/host/ufs-mediatek.c       | 2 +-
 drivers/ufs/host/ufs-qcom.c           | 2 +-
 drivers/ufs/host/ufs-renesas.c        | 2 +-
 drivers/ufs/host/ufs-rockchip.c       | 2 +-
 drivers/ufs/host/ufs-sprd.c           | 2 +-
 drivers/ufs/host/ufshcd-pltfrm.c      | 4 +++-
 drivers/ufs/host/ufshcd-pltfrm.h      | 3 ++-
 12 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/ufs/host/cdns-pltfrm.c b/drivers/ufs/host/cdns-pltfrm.c
index 3ef62acb04fa..f6a19a5d7f14 100644
--- a/drivers/ufs/host/cdns-pltfrm.c
+++ b/drivers/ufs/host/cdns-pltfrm.c
@@ -292,7 +292,7 @@ static int cdns_ufs_pltfrm_probe(struct platform_device *pdev)
 	vops = (struct ufs_hba_variant_ops *)of_id->data;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
index 454ac88c357d..5ac1bc8ee7ce 100644
--- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
+++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
@@ -62,7 +62,7 @@ static int tc_dwc_g210_pltfm_probe(struct platform_device *pdev)
 	vops = (struct ufs_hba_variant_ops *)of_id->data;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index dcca6be5dad0..061666125fa3 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -444,7 +444,7 @@ static int ufs_versal2_probe(struct platform_device *pdev)
 	int ret;
 
 	/* Perform generic probe */
-	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops);
+	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops, 0);
 	if (ret)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", ret);
 
diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e01467a9b..c96ebf12c218 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -2137,7 +2137,7 @@ static int exynos_ufs_probe(struct platform_device *pdev)
 	if (drv_data && drv_data->vops)
 		vops = drv_data->vops;
 
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index 5217e2e294f8..8537602a594a 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -528,7 +528,7 @@ static int ufs_hisi_probe(struct platform_device *pdev)
 
 	of_id = of_match_node(ufs_hisi_of_match, pdev->dev.of_node);
 
-	return ufshcd_pltfrm_init(pdev, of_id->data);
+	return ufshcd_pltfrm_init(pdev, of_id->data, 0);
 }
 
 static void ufs_hisi_remove(struct platform_device *pdev)
diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 7691349c502a..2e1992e0125a 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -2438,7 +2438,7 @@ static int ufs_mtk_probe(struct platform_device *pdev)
 
 skip_phy:
 	/* perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops);
+	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops, 0);
 	if (err) {
 		dev_err(dev, "probe failed %d\n", err);
 		goto out;
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 979d223230a6..301dbf4f5d88 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2974,7 +2974,7 @@ static int ufs_qcom_probe(struct platform_device *pdev)
 		vops = &ufs_hba_qcom_vops;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		return dev_err_probe(dev, err, "ufshcd_pltfrm_init() failed\n");
 
diff --git a/drivers/ufs/host/ufs-renesas.c b/drivers/ufs/host/ufs-renesas.c
index e418c5878038..4267202185d8 100644
--- a/drivers/ufs/host/ufs-renesas.c
+++ b/drivers/ufs/host/ufs-renesas.c
@@ -535,7 +535,7 @@ MODULE_DEVICE_TABLE(of, ufs_renesas_of_match);
 
 static int ufs_renesas_probe(struct platform_device *pdev)
 {
-	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops);
+	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops, 0);
 }
 
 static void ufs_renesas_remove(struct platform_device *pdev)
diff --git a/drivers/ufs/host/ufs-rockchip.c b/drivers/ufs/host/ufs-rockchip.c
index 8ce6534a73de..600460aa118f 100644
--- a/drivers/ufs/host/ufs-rockchip.c
+++ b/drivers/ufs/host/ufs-rockchip.c
@@ -253,7 +253,7 @@ static int ufs_rockchip_probe(struct platform_device *pdev)
 	if (!vops)
 		return dev_err_probe(dev, -ENODATA, "ufs_hba_variant_ops not defined.\n");
 
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		return dev_err_probe(dev, err, "ufshcd_pltfrm_init failed\n");
 
diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
index 8c0a13e95556..fbd53cc4d3c8 100644
--- a/drivers/ufs/host/ufs-sprd.c
+++ b/drivers/ufs/host/ufs-sprd.c
@@ -415,7 +415,7 @@ static int ufs_sprd_probe(struct platform_device *pdev)
 	const struct of_device_id *of_id;
 
 	of_id = of_match_node(ufs_sprd_of_match, dev->of_node);
-	err = ufshcd_pltfrm_init(pdev, of_id->data);
+	err = ufshcd_pltfrm_init(pdev, of_id->data, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
index c238f6073ad0..f8b2d64b6b4b 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.c
+++ b/drivers/ufs/host/ufshcd-pltfrm.c
@@ -641,11 +641,13 @@ EXPORT_SYMBOL_GPL(ufshcd_init_host_params);
  * ufshcd_pltfrm_init - probe routine of the driver
  * @pdev: pointer to Platform device handle
  * @vops: pointer to variant ops
+ * @flags: bitmask of UFSHCD_PLTFRM_* flags
  *
  * Return: 0 on success, non-zero value on failure.
  */
 int ufshcd_pltfrm_init(struct platform_device *pdev,
-		       const struct ufs_hba_variant_ops *vops)
+		       const struct ufs_hba_variant_ops *vops,
+		       unsigned int flags)
 {
 	struct ufs_hba *hba;
 	void __iomem *mmio_base;
diff --git a/drivers/ufs/host/ufshcd-pltfrm.h b/drivers/ufs/host/ufshcd-pltfrm.h
index 0a18a8aed94d..0dc48c8d89d5 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.h
+++ b/drivers/ufs/host/ufshcd-pltfrm.h
@@ -31,7 +31,8 @@ int ufshcd_negotiate_pwr_params(const struct ufs_host_params *host_params,
 void ufshcd_init_host_params(struct ufs_host_params *host_params);
 void ufshcd_parse_gear_limits(struct ufs_hba *hba, struct ufs_host_params *host_params);
 int ufshcd_pltfrm_init(struct platform_device *pdev,
-		       const struct ufs_hba_variant_ops *vops);
+		       const struct ufs_hba_variant_ops *vops,
+		       unsigned int flags);
 void ufshcd_pltfrm_remove(struct platform_device *pdev);
 int ufshcd_populate_vreg(struct device *dev, const char *name,
 			 struct ufs_vreg **out_vreg, bool skip_current);

-- 
2.43.0


