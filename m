Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E067606A6A2
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 08:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IhPEgz9J;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bik1U+HD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z02KDDwd12LB7N3DdeCll57zs7fGeHNaXmq9eyl3SBY=; b=IhPEgz9JLyW5fxA0mPE85yx8b7
	yeus8XPUATaDyaV8ZbtM1G+EbUJXDWzyYF7vq3qQ3HRNXDC50PUyf/4fIgcVSh+sToVEx1Mbr9Jyw
	LKch2HE0C35OOihosXC6KHM0G5tLl/UHo3VqmYYAzPuzDN9kifkGXGAqQeelaV8piqP1bv2c46l58
	22OPF1V1qwX2nvneS6Tpy+BBR5QgP9xmGRVRTjhFzyAtRlAQkfcumDu37m/bGLDvhqWt1ZDA4V5zf
	pw77fB39UkH6Ah3zJSNXRILTdicY0fUQHWByam19zFeGKOlcn1IVKHVSRCMXPmVYcb+Ue/0RqAVnG
	JvI2vDKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOm3-0000000H9vJ-4BXU;
	Fri, 04 Dec 2026 08:36:12 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOlr-0000000H9kM-1XGn;
	Fri, 04 Dec 2026 08:36:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oFuK/B1XQp8jJ3SG/bZLvrtAiTLm8baHVhcZQ0xdEvq1YxxHnGJnPmC010Ie0FimHStlj2WdC3JaZZNLK2rBUslr9ngO2Lz4b0Q5F8f8hyo4qm14YCQb3m7EBZCKkIqagr66hAEwBlx7adrm7TL+12o7WFljIGA9NQ4T9LMjmjlxRswINK6x8zOKI425TojQ1iIh8hEshdD+3etp1j3dyk/GDLoz3uEiZKhsXzEGcpGS/NLAq1uFTN7rdQ9RvTd3k66JobG4U5KwrwqefRBEfx94DSU53zlU+bVwfdoPZJm5+TuIqAYNuOnY8sE0noaZb6szcUSOibgEh6NOfo4sEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z02KDDwd12LB7N3DdeCll57zs7fGeHNaXmq9eyl3SBY=;
 b=ZQcsH0SCji7sB688/1tn8t55x6wVOJZZHPzvhEkh4pumeXwuFFC47z/lRid6t9ySunTr0M4wl91jH22HPBeYGkX+2173yuwsqDvVNTneBQWmhUYzA8paBMs6ew4sSQLnOdqSF6rWmdkgGg5RZ1vXHslf0kX50NNw/o9twNYjwHKY6oWiNryiw7bhBvK3lpnID3YIeXzmKtawt/rZSY4fP1ZyVwgYVy69/0aJjyBiquu93GY1ObzIh8a/hA6Ogt8k8U/i/kzwr0JGdPQaB9W1HEXi3Q7LrBRTVWwQP6eH5R4UTk2QySZQHSgfMMlJFj0yE2oyH7pkOu/uO3i7xNDHpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z02KDDwd12LB7N3DdeCll57zs7fGeHNaXmq9eyl3SBY=;
 b=bik1U+HDISHYKtVZtYj/41GwcVxztOxkqR2WPwVrPnJ0MJku6U396mKHKri5ZkZ3zHsuDm5EeTGx6lQqyBilCu4iiI94nGhlVZHcSjxQ5tAQdVUWIxalGUT3nfC7o7rTFvGcrr4qVM/5TY8Hg17abmUdyYP44i4MewkitsUf6/EmAk1jrgWXacAzTtxHOTp9ST4wPHTzVAakRHPl6tRgVlMo/VFXaETqgBk2RHsx4aIvHdx8CCRQqYY6YI8/ARWqc7NNfU2m4NjicIjMNBh+CTyc5Ui730LKYvOGjpAjDn1Zg+9fTbSI6PkIRQZURMg0Q80dwy9kH5wJpeMatz41KA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by DU0PR04MB9670.eurprd04.prod.outlook.com
 (2603:10a6:10:31e::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:35:47 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:47 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:10 +0100
Subject: [PATCH v12 01/14] ufs: core: Return a negative errno from WLUN
 suspend/resume
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-1-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373340; l=1602;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=gmKvJS5ja+qFfQcSHziMGUUrnqG+N63YieA9XdI0orI=;
 b=WFCjqszZmHaO8CWFxpvKrVTOz9LAcR9LKbSZptFS39L4A9djsX4nHFhyLWMtU5A3TpRjXohkO
 mswrw21nq1uCnZBqnAVF1jFCTwoRoQgswFdDOwCRlwbskpDicjk8KE8
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0035.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::19) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|DU0PR04MB9670:EE_
X-MS-Office365-Filtering-Correlation-Id: 0042a9b2-e07a-4435-3819-08df51e197f2
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: dPUH2DGcpJhCO+g8+NUfpr8CzcbJmu90rt216g6hZiyNzNbjJdIUvL1Y3F06mborFPHqeKcuoGjbSWS9AFXN/ElCNo4hYsARq/pZX/8S6phVZFkyvADJDDl+jg88h+DByZA6OLaZp+R6ldCekXA2b4EeA4Wuep5eP2ZYa/oSBOBT+qOuNBc0ILWf/MVjIveEsoQfvgYfACsiZYZT74TlBJEJ4I2tJGKJoWDryPIC2kyBbpjPW/3+DXkqIq/15V+6KLud/nzuNYKVltf7xk2o+5XuP2TwG3Tkxf13VOY9A/5UozzwgA3ODmoP1Lk2D3nY1fyEZpYYOmycHOH8ge+YvB/L8h01FYdOPkgT3yE/Oggf/MLKDBADufCKHn52blt2aB6iOHkI4R8W/40F8oI4UbWU1HNXC1Wp9g7wRWSEV+ZP7s1g6A25Z09Qb5DEf1/JMK6eRy+F0qFt630gluILkGq6l8oZjG/siH0/1sL1e4wrdZIpI4lntHZcYgMmD/2SJZFn1mkJkqfCwGJ8uIRdtMPKFV6EkU2fLI3646625w7ggXpFM/Umy/LcV1ppqzCVeRV7RCqm7cfzYlqWZrxZMpMsc+HvjWIPARP3EvsLcCvSXZF5fU0rWjmTnLv9OKKdsyR8nfT9dHLXOoa+DcuSZp8KaObFtqCJIpgvr+wXD4N5Z8fHYJvMCPA9PlKzSuHW4ImnI4eOZKFxwJ4aCOxmLQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12558.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VnBJL05PQmVqYStVT0hUMXlhZW1wR3hwdGZPRjZUbUZnT3R4cTZEQnlhWDdl?=
 =?utf-8?B?eHhobjZlTVpLYndPdmxvb0llaEVOK3hBdHBGd29hUmRVN1c1Q3YzNER5VGFp?=
 =?utf-8?B?eks1SWdIQjR4dlF5bzVjb0J0TDJKbUtFYjlWT1BqT3NUS1JRUkJIVERHQkZQ?=
 =?utf-8?B?bFJ3S0UxSnY1ak5lZDRuM2c0Z0Q1Q3pMdU5NeWRvZWQ0QkpUSW83KytmSU93?=
 =?utf-8?B?L3VlVm1zaGdqdlRIR1lSWklZa3BvWENDVWVmbHk4WDV4KzkyZjMrWXJNaHJH?=
 =?utf-8?B?UW1pd1d1RHliNzdkcDhRaUo0YXpwUDVWL3NlTFM4TEYrcWlnTTluelYzMkRB?=
 =?utf-8?B?T0ZpTUg4aERrRGZPelcxRWsvbkkva2JVL0JuTWNBUVhzZ216T1ZPMlVJYmRa?=
 =?utf-8?B?cE0vYTNrVVRWVDV1ZnEycGFrdHRFR3Z6ZDIrMDBwV2hDWDZCdERQMmxISmt1?=
 =?utf-8?B?ZmRpazJUb2EycDAzdXNPYXRmRVk3MXZ5c2pQV09nRDdDNEpMcFErUzgxSmpG?=
 =?utf-8?B?ZSt1Ynp4b2U5YWpRNEZmYnNFUW0xWHNVaysyZmhDRSt3TGROak10WklTZWFP?=
 =?utf-8?B?azdNTytEVG5kMGlOeXhKcWxvdThoQldvRWhrcmpPWC9kN1ByYkRpTzh0bTEz?=
 =?utf-8?B?TlZ2OERuczZGK0lmUi91MGg3Ui82TXFCeFNDeHJnSWlzdC91ZkNVbXJydDd1?=
 =?utf-8?B?VitBSHNRZTFyZG1jMlVEbVYzc1Q5N0ZjT3l3L01jdVdBNU95OWVTWDN6cXYy?=
 =?utf-8?B?WkJpdlB2YVVnZnkrNlIxdFoxQkVpRDIvVjRIZzVNSktkMDA4bkZ3dVJ2bEl4?=
 =?utf-8?B?MHRyTy9GR2Z1VGpTdy8vVnNBMU8zNVhiQmhYRUZSNUl0Mzc5Y1JCMGFuZ3Ba?=
 =?utf-8?B?U1o0RFB3ZmlsY3R3WjdBYmp2N1BpZldUVU52ZVlyU3F1em5pS05hOVgybFRG?=
 =?utf-8?B?REE0WlBiVk8xZGdFdUJWa3RiUGNPTzdtWVJBTTdoSmtGa0hBS0U1M3hacGtB?=
 =?utf-8?B?YzJQZng3dVo5TUFNdGlVcjNTaUU3VzhkamZhK2oreHRsYlFSSjdCeEFjU2hy?=
 =?utf-8?B?V0d2WjdCdFhnQUFiMERKM3EybXA1bUpDRlgrL1VTdncwVCtpN2swdDlJMVpn?=
 =?utf-8?B?aUUzVlZzMWdNRk1EdGpoY24rb1ptQU5WQlhsQi9Ha0Q0a2NzV1JXU1N5ajNH?=
 =?utf-8?B?cmhldGp2SWFCMEFxcDBpcFdPczJzcUltTEN4NWhxeHBvdm41SEwyb1FGcG9u?=
 =?utf-8?B?SmZkS203R2NQZkRwL3NwNUh1cGhZWWJaUUJEYjBtTkFRcHRKRkdpWm5XT200?=
 =?utf-8?B?S0MxdlA1OUJuZWFPUFJINnRzVkxXZlcvRG50Tk1GMmY1dlNxRzUvQ2xabThG?=
 =?utf-8?B?Rkl2WE1Bd09wTjd1UWlwcVVjbDdxdWhlZFhlVUhtekJhaUt3UTA0V2toMVdp?=
 =?utf-8?B?OTQ4UzE2aXZ2Zjh0QnpaTkdYN2swVnNtcmswMzViMUlwS2I0UGNYbWZ2VnRV?=
 =?utf-8?B?M0lFUk9iZ0FWQlNTRUd6RWJFUlZWRWQyNkY3NUhVUWg4V3FsZlVxejE0M2tI?=
 =?utf-8?B?UStmRU0rV2JEa05CU3FEL1k5VkcvUHZjL1JtMksyU2dZSVdwZjBPV2xLODY0?=
 =?utf-8?B?UVNyODQ2ODNwcFpRZEc2bjZ3anNOZkV0QVA4UHNSZGVzQXI1L0ZJeDd4VDBO?=
 =?utf-8?B?eGpJT0JyYitMUmlNVSsrTmJHa3VoZm5ManBlTmdZZCs1TkR6dzBoaDlDTFh6?=
 =?utf-8?B?eDEvK3czR0lTV0VNVVJTRGtlejlSQTJicnRXeWU5Vm5RTHEzWGIzdGNMcFUz?=
 =?utf-8?B?R0R2S04xTy9rYWtocXF4UXNkSExiWUV1d2FlUE9rWFFWRzA3YkJSd21GMU5R?=
 =?utf-8?B?M2Nkam9sdDdaTzQ0YVJkRklYZUhURzRYNnNUbjFySStpMVBqNzV4bTdsMjBo?=
 =?utf-8?B?Y0g4RjV5ZUE3L3F1dG5PVjh1MzNhNG12a05PVEVhYjVBQ2hKbmYxK1paMi85?=
 =?utf-8?B?UjlWOFp6RmNFQ09tVE8ybzM4WDlTdTgybXhQc05TREV2NlBkWW9XVlppUGgx?=
 =?utf-8?B?TFFHelluaUVKejhtbmdCNzVha0k1cCtOaGdwTkRsc0N5S2tsZnU2dWhBMXFz?=
 =?utf-8?B?YTczMCs2Z1NGSTdXamw3T3pHVHFjS21ic2VMQUlhNlFKV2tUSEJYMldsNjls?=
 =?utf-8?B?VGpxU2ZTR0dhM01IbUcrMzhITldnUEw0Q2pPREhRaVN5MVhudnp6K0Zpd1FR?=
 =?utf-8?B?ZjdhaXpPVStXVlBvNTVqOHBNMktraGFRMEJhOGpqNEJUZGJrdGNxVGZtZnN1?=
 =?utf-8?B?dUZwMklEako2RFRXWFJ0WDVLR1BVS3RUNThCeHdGU1FrMnhHaklGaWEwQUZ2?=
 =?utf-8?Q?GLfSvzqUnGOLwgcQ=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0042a9b2-e07a-4435-3819-08df51e197f2
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:46.9724
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FwcGqeo9LcmGdYMDkAWanviuW4IIDBSTLsq8pN6o8cwxXiRb1ft8+RkjoIn+Fxvhcy1fyfV/KKM1tvdP1Xfshw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9670
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003559_655415_835E7F1D 
X-CRM114-Status: GOOD (  12.36  )
X-Spam-Score: -1.0 (-)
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

__ufshcd_wl_suspend() and __ufshcd_wl_resume() may return a positive result
code, e.g. from ufshcd_link_startup() when DME link startup fails while
restoring the link.

The runtime PM core treats any non-zero value as a failure of the WLUN,
but rpm_get_suppliers() only checks for a negative value. The LUs
consuming the WLUN are thus reported as resumed and receive I/O while
the WLUN is still suspended.

Convert positive values to -EIO, as ufshcd_init() already does.
Do the same in __ufshcd_wl_suspend() for consistency, so that callers
always get a negative errno.

Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for wlun")
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/core/ufshcd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 3c28bc67c65f..a6817e4bd1f8 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10553,7 +10553,7 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_release(hba);
 	}
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 #ifdef CONFIG_PM
@@ -10654,7 +10654,7 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	hba->clk_gating.is_suspended = false;
 	ufshcd_release(hba);
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 static int ufshcd_wl_runtime_suspend(struct device *dev)

-- 
2.43.0


