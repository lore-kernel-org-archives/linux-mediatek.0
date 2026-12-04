Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05049606A339
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 08:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sbyLnqmK;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=me+GYfl3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VXnF+epV9QPI0sIpFNNWS39K7Eu7w1oUmq9rNsp7iXQ=; b=sbyLnqmKm247G3ZFkPFbnNODOQ
	LajpHFQbaxx2/cmg99znW7QQtL2PoB0Q6epkn/vj2cM2vTJLh1D5eJ4OBDjczSAQT0K/5iyqNg4b6
	1DWj07DwkMN/EgWl/KXuNn/nZoCdafZtLNHvDblsQw8MZIdbU/poy3+MUSkTcnJbo7c7u89oq0OgH
	vfOY/Wd8Pf7x8Jg+n3SaAT8UUgTaYA0pyJHuDa41zxYujDSS+sWWGhCN5n/3UEBA2XMGia2Jj2WJj
	mC09uDvva4wiHumcXjsUjmS8WSujE+gDXMD+77VB5tfA6OVchk33JrIpbcTDsWFsZonXtIDjEi4mC
	leMug4nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOnY-0000000HB6r-0hVH;
	Fri, 04 Dec 2026 08:37:44 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOm4-0000000H9tn-2PIb;
	Fri, 04 Dec 2026 08:36:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BIwL8RWBPX42Gt2Ui27sI4AgdVY6lAdYHKzmKzDj0O9gRjIEqe/2w+jwgRmpsMEPcS+/Rhg4xnNO7k3oVQRTdXE/dVs+fJ4Ij9BzHnRTLQCzq1nwVgASpGdoIgeiYv0XPt/hG/N1JvnlMYr3b5+x292x2TJiWKQcQxz1CQ+WLIDfPeM/P4pn/5Aj/QWWrUhVtm4PNNQ+iB8A7fJ8Hg0xshq2gWtKYWIC9gMOXaRmwZ2fOxzV1XwVpLmyVEBm5dxZOntQuXDnPys8ICOAXLryYZUJ72DQHiK4FNDolbii3oA15wNvLynqaTSMeFdIJzS8pG7NicAHiIDRZyiPBxvpPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VXnF+epV9QPI0sIpFNNWS39K7Eu7w1oUmq9rNsp7iXQ=;
 b=sR/F6ry050iGGo+zbiDJ3iLk0TuuiKVPRWRmBmivNUFzkqqu5ArCjb2Gd/czoaP5cadIAM0+oGrPdGhvuNPsxsBcvkdFj12qb9hFlnyfGa58ciX7VnKr5QFNugOgPZiPtlhj45ey/6NF94a4L3pIdEmlpoIM556QsfvIMsNRepzIrEsnpg9f0imU3ItTtmDucPy8+ZWxhg9awR/IdPlR9atBXlx1Pzp3uIoMlARz97gkAxQI7BqZHqr1UV+omiR1YRn8veQwByaBsmBMZWfQCGfwAVO4NoDCvVxhqau4M+bc4NsckZWpggACYXpNHKtM0LaKf3Q++mKRujp+utS7QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VXnF+epV9QPI0sIpFNNWS39K7Eu7w1oUmq9rNsp7iXQ=;
 b=me+GYfl3oYtIpRFI1DaY6rLY4E01QF6imUMxAH7ll8hzdZTtQlky9UBNbiWd7YSuazPIINZrcCLZcPu+iQ+VfCx6H8/UfqJIWh8edDNKbYt+Oju/OL+jyA6kmukgvGjAoq08Qw/Ancgry3k/FtrCVX8yNDk/EzXCDDY7Ugmpx0MV/IkXwb7jf+Y6kQTd2Xoa4nsptU0FZl0QqffUOii+UBqQ0nQRmWtozKaumF0KLixtAsCJkiLbm4wZxIoRwKJpha+yUxL/RitAe5QgfCkHoDEV4eOkmfzca7os0mg75GjtyBz81OdpRUyrx56WEYQpAEAOxz+WCluzztTcFEfkMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by MMZPR04MB709273.eurprd04.prod.outlook.com with
 HTTP via P2P; Fri, 4 Dec 2026 08:36:07 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:36:07 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:21 +0100
Subject: [PATCH v12 12/14] dt-bindings: ufs: Add NXP S32N79 UFS host
 controller
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-12-4cf32fc871a0@oss.nxp.com>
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
 aruizrui@redhat.com, echanude@redhat.com, clizzi@redhat.com, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373342; l=1895;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=npg7LjFg+o5PsGf9hjoF4G0S826954lmA3/+v3+fS3w=;
 b=1H5I0ezGyKENRPR6NTa5k3JeAEGQNcrdQhuUbVfu/4QCIGyJf0vDEELfb729aUurNXpnjWlet
 nyGfiXwg0gtAP2Ud1ygodePz7Nck9j0BILwdOfV2UnBWjVAMBIw7RW8
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0064.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::16) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|MMZPR04MB709273:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7da99d79-0211-4d7c-9dc8-8d2b51e0726f
request-id: c0238e9c-cd85-49e2-148c-08df51e1a3a1
X-MS-Office365-Filtering-Correlation-Id: c0238e9c-cd85-49e2-148c-08df51e1a3a1
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|19092799006|376014|7416014|23010399003|1800799024|11063799006|261009223027099003|3023799007|921020|18002099003|22082099003|261026121527099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: RzDCVt+wlm5vV69uP2rh9cevpeEXKX1gD3KqMzGRN1d5owRJk6WzbGz+4j9irPlEvhAECXnlpboV3lpMeEB1agV4lUJOdT9uCCu+UdLuHDU5cu8gGXZejmMtl/+RtmpAYs2IKoA893lTLpR5p1/mE1NKhpmZ49Fl/WLaDP6c/mughCokqh2oEWGSh/0jYY8aHsvsVj6Kzu5N2XbfL1IgFDRG80gSEYn4G1BexZIvmAGd4jok5b9oDD1K+vBBdB2CQiQQLvrvoROw+yQ/8Nja2bIqU7BgbH+PtbIzH4sa3KTO31jehjcKU8vpYZ+Djyy5Od7AjgroPCiZJveVtfLLTxuOR6KTz8oOW4dUYdzqMVKO7DPWgWbe3gw9dzJYPB8Op3diNlBDOgpf7XZm4eBGHF4Udvi/Nib1LuYq0pWUsCUOhI6IcepqLrqs3OyCyUrUiyXuxMaKVDg2+O76Olk1auiWFCyh3RgJE5vGhrc5+pIJhqua21m2eBTNVQAkGA/kjfl5O4VvOoFNh/UG2sbnR6J/zT1hZCQ/AmnM3U0dvbjrCUe+1KqktBBYcmdhd9XStVbYlHUdaXkNSzaVKTb/iwWAK8hKmSE1zBbZ/GzkT83TTxeNclKAvIMrSUR4kuIZF0Q7bx1Xensz0DaCXAdB5xqMpiTCBx8ReenbFEBTl7Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(376014)(7416014)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(261026121527099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eUUrM1laYnNPZFJhZ2hVdmZtUjBhRTdWc2d6dDUrU3UxMjJTMjZleDhkSnVX?=
 =?utf-8?B?Q3FXblZZaFc2K0VmczJURWxpcHRhQTVobW12N1p4dWIxamVpekIzSmIyRzhI?=
 =?utf-8?B?OUhnQnlNZXczRFk3OEtYbVV1dzNZWmM2cTdHMW5mTms3SWV3aUxOc2lIUmZT?=
 =?utf-8?B?OWk1RFIrczZoSGlNRHJCVzYySFBHWDV3VWhmZ2M3QTBSdURsVEgrSlV4Wmc2?=
 =?utf-8?B?NURGcDF5bnpBY1NHMG4xdnVtZ0hDWmlCUVhNb0pIdXlEeFd2SjVQb0hyeDhW?=
 =?utf-8?B?d2hIdE5vU1FZVVREVWc1dmw5OVI3cjBkbElvd3hxSFZpSHFXWFQ4bUFEc2sy?=
 =?utf-8?B?WXA0ZXJaNWxlU3h0VFdySW9HWU4vMkp4UDlQQWkvZFYwRnhJVG5SN1NQaXNt?=
 =?utf-8?B?aVZFa0x1dW5QL2Y5UVlNMk9yYzROaFRFcm54TzZpZWJMZEQ3NW9wMTFCZytz?=
 =?utf-8?B?MlNBdXJQRy9yUSszcWV2dzUyZCtieEJtcC95Q2xEWEkxWU9aZkVETHVNUk95?=
 =?utf-8?B?RXpNVGFKdTFsbWZkOHVRY1JaTnpySkZGUDUzdk1FZVZaSFZJcVJ5REd2Vnlo?=
 =?utf-8?B?WlBtczhPY2wyaEd5Z1VwTGdvbUxMMk1lYk5maUNmUUJpQ0cvcUI3ejcwV0pI?=
 =?utf-8?B?Y0lPamxDcGdLK2dZU0xZcUVuNkp0T3RGbHo0cmd2OWNjR2JvTUhmTVVMTFNr?=
 =?utf-8?B?anowZG5iNUw1eTNKWTlaK0xBUUltWEZiVWR4bzlDL1FZcVBwQWp5aktUSXMw?=
 =?utf-8?B?YUpQR3hlVXlkaFFGQy96QmovNEwvUThzQ0hMTHlqMGI4cUNpYS9XRFB1QlJs?=
 =?utf-8?B?MTZLajJXVzBlT2NVQlZpd1hSVGd4dnNZWERoVkxCWnlqMUR1OFFldHFmdG1J?=
 =?utf-8?B?amE4eXJZc1RDNWt2d3pSY1dDQXJraW1PMmN2SnpCT0ZtSEVJcWFlY1JxQnVO?=
 =?utf-8?B?ZlFYTUMxcTJUblBrTW14TzFEK2ZVaUNZdUhwRFNNS2UxZlFUTkhvNVBTQURw?=
 =?utf-8?B?d25ERkxiZENLWFhBd3E1VXZST0lGRTZHL1dsMjcva21XTEkwL3haTmpvNElL?=
 =?utf-8?B?UWMwUWQxenNOK250SGFibUdyOEJ4SXROMnZPNjlvSWxCT2wvNUlqbnZSeUZQ?=
 =?utf-8?B?S3FuRHQxSzBobjdWZkZXWDl5VHFsem9EVDdjRkdjNkVrTTc5alg2SkR1aDk4?=
 =?utf-8?B?OXhBNGdkUDdVbTFBZXRDeGpLV0w1eFVHWDFjeFYwcjZ0YmJmSzhYWm82dXNY?=
 =?utf-8?B?NVhFTDdpdEN5WExBYitIN1o2bE5tV2xGYkNRNEU4YnNMd1ViSVgzaCtxZUY1?=
 =?utf-8?B?ZTBvNGs3Q3U1KzhMa1FZZlg1N1dCVGR4MjZhc1l0Nkd4MWxUTHNuQThJOE1S?=
 =?utf-8?B?WCtiRml5eTZnc3IrVkZINld1VkZLeXRKRnhwL3N0L0o4OEFzN1JaZ2JJWTgx?=
 =?utf-8?B?bFlONEw5ZW5UUzZtVXo3TlBtK1JYTHl2WHlESDhmS2dxNjF6QVN5ZEQwUUJr?=
 =?utf-8?B?Umxmcjk0Qlo0OGUzeUN3VDllSnZnZCtmUHBUNlExSnpkay9EZUxyNll3Ly9S?=
 =?utf-8?B?MUhSVm05WHYydENrWmw3UEVWTzlld0hkdzVVUWVsOVNlZSsycDVCNUNxZmhL?=
 =?utf-8?B?aFNCbFp1T3FBSzhpcGRtb2VHcWlGOTBRMTV2K2U1YUlLcFhjLzVWNkl6THN1?=
 =?utf-8?B?cUF1M1o3eUJMNy9NOTdXWXdNVUVvQjJKb2cyY2IrZ3o0WC9tUDcwelFqYXEw?=
 =?utf-8?B?YnpJOVZlVEw4bHZuWFRsZTZFeWs4N2NtcHY4TFBXNURnUjlkTGtJZDlSVjRz?=
 =?utf-8?B?U2J2LzNxdDlpeWhlZ3VpK0ZKUUp4NVdCbHAzLzNQZU5NV0ExRHJ2NFdJbjdS?=
 =?utf-8?B?MXJtY1I1bG9OZVJDMGdoVFhleUdPOU5VZzhEUHhieWJQVlEyS056SDhZYm1u?=
 =?utf-8?B?RFVmelhIdGYwdVhEOWExakVrMDI4dWNUQ1p5TkJlZW5kOGNGV3NhNUZ1SGg0?=
 =?utf-8?B?S2NYaUJDcisrVmwwQ1RXb1pVamw4Ymw4c0g3T1NuakozVnBmQ0lQd3d1NFN0?=
 =?utf-8?B?NWx1S21aaWFQZlRrTkhKQXUzWjI3SjF0MldqY2RsdUZZblg4dys2MU5wMkI5?=
 =?utf-8?B?RWRvTUVJaE9UWHJCbWU3dXROTU12TzA2R3RPQ3BmcFJ3UmIrSnE3aS9iN252?=
 =?utf-8?B?Smw0VEdEQS8yaU42WlU3RGdYL2s5TDZsUHh0Q0JUdXh0NTdaVGc2bnJBV2Ev?=
 =?utf-8?B?UmpGSm5DVVBtY3JBVERqWWVFNUNUQi9YZy80dTVYcU5vM3IrcjJCK01icXM1?=
 =?utf-8?B?dGlWNU1DZUlQazI0bEE4ZHE2MHUwL2NzLzhtUHRwTWJxdzNOSi9pY0hZbCtm?=
 =?utf-8?Q?wCQMPoqYKOg4/B8o=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0238e9c-cd85-49e2-148c-08df51e1a3a1
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:36:06.5509
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HHQ2ZjBPcUnR+KLODYNWIfzk9nheF3IEBZCfcHlpXnOyicD1vzmrFD4Ea4DIqtjS6KIZPdgPWbn3k8EAHTHaFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB709273
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003612_741452_496D3665 
X-CRM114-Status: GOOD (  10.35  )
X-Spam-Score: 0.0 (/)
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

Document the UFS host controller on the NXP S32N79 SoC.

The controller has a single functional clock, "core", whose rate is set
by the clock provider and is not scaled.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 .../devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml  | 55 ++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml b/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml
new file mode 100644
index 000000000000..1dd0afbdec54
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/nxp,s32n79-ufshc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP S32N79 Universal Flash Storage (UFS) Controller
+
+maintainers:
+  - Larisa Grigore <larisa.grigore@oss.nxp.com>
+
+properties:
+  compatible:
+    const: nxp,s32n79-ufshc
+
+  reg:
+    items:
+      - description: UFS Host Controller registers
+      - description: System Control Module registers
+
+  reg-names:
+    items:
+      - const: ufshc
+      - const: scm
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    items:
+      - const: core
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+
+allOf:
+  - $ref: ufs-common.yaml
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ufshc@4ac80000 {
+        compatible = "nxp,s32n79-ufshc";
+        reg = <0x4ac80000 0x1000>, <0x4ac40000 0x1000>;
+        reg-names = "ufshc", "scm";
+        interrupt-parent = <&irqsteer_coss>;
+        interrupts = <211>;
+        clocks = <&clks 0x92>;
+        clock-names = "core";
+    };

-- 
2.43.0


