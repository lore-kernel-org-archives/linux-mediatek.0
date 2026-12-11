Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E093606A696
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1AHNRolN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ITfsGrWf;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mZiNI5La
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=; b=1AHNRolNTfzVAtEHfA+lWQWsgi
	HLWczohtpezg32V4x9KK9BQ2QxFdiGHs0V04kxQ9nHzWDOEmDeDM7I339i3RaCofYjUOu7CRGypcy
	+iwrkZcjkOKuPT89fCvQLaJy0EXFbgShbC48mOGU7c8WlEnZ5t/U8lk0w6FZCxkYUodt5rC5ns3wJ
	xt/nKaUNmyvvnepPjgSkgh0/IjZ2cb2jXUPAxT8Y5ZBfWXBbFcFEmjit/hqF+/J5p29i6fmu/X79r
	iFC3bFDwbgz8qKPEyYHQMJM63iuowP1IES5q1akYpE6RzEzYph2k7Xq/eB7gcglkrMWApFwJNBAPu
	N9GRIVmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8W-00000000Gut-0s9v;
	Fri, 11 Dec 2026 09:41:56 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8O-00000000GZc-2Uf8;
	Fri, 11 Dec 2026 09:41:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=; b=ITfsGrWfWI9KVF5BCN+TuJf3l9
	4OxFBE4LQuf8qXqE/YgWgBUzaXv1Eaa/9dW0sKTwVsHL7ckox57HcTZZRzKog9xXGtRlWiXyRNF9/
	Pv8tRX+CIGnSzV52cNdTCHPPN5US0jnNDEm5uozmmPmHNcTsXitpWfe6zdbLllDgG4Hu3JzkBuWA3
	YRfK3TDf0QFk8YbfZizuDd0tEmJBQPCY8ofea74/v3YU4cVZ95xaZQI88JWA5BiAPRZjKY0ZUawsw
	2Lmh+t78+jgumUQqK+f6JaEXfl0nZs3+kx1yGEkfFQBmhC+NROJFCZTOlJ6o6G/tEbS/bZwNKgdZM
	YEwO1kUw==;
Received: from mail-westeuropeazon11013002.outbound.protection.outlook.com ([52.101.72.2] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8K-00000002UDh-2Ctd;
	Fri, 11 Dec 2026 09:41:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GJn8JQlt6f7zV853u29/q29sTec4sx56ElYnqdHwJBnLd4Royt/Q+VuCGvmJgp6CynlyBIEC3rbpb0e9Orz6gR8lJpWeK5934x6RaGz20WzwITIr1epqSUN4kWilZDUEiFy5pJ2KSzJ/v5sCrydHZ3DWhDQPI7EdrcMxmCdOp5t8wvC45whjDbUsj/1Pu4hpw+lhJGgS4rGYwp5Qn0etKWF55QcOn/cA9PjDAgKtU/hu91qxjy9pGKkmmZF3fhTRbEvESjSS+sB+uWr8KnZS5tHhKB7xYbRIC9Vw3MH5tHghogX4DpClFbQh5do8QRIRM2Cbnq+oXjh7OmkYhhi5NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=;
 b=BkCtXjRQUn1PP2iatKabqxtK1k9EwaZsyzuUp4Yfl09ikcrFnhhg+ySma+IebeZau5nG4wZir8L3ta5jzAM9VnfRvvUwqolHC9GzZ1HH6rLxkHSxBfLRG3W8z4uDeQwIdUqY5ec+CDsMITcrQ0Mi8mGWFUbQPnxfauC9DtlcNBg4pgvMcNKMYxt9hXqa9AGqBfSWcU+TvZ96Pdar7UY29nbkekI+JGbFZyKGZF2952gsYWTNYALqm5FzWFmyYmm1XxE8nLoWmvJj7E263Zw538mcXzzdBHuDFoFf1zUQIPHmR5seN1mHbXkAWW7mOEIuOR0VTg5UimKcL/2V5/M9rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=;
 b=mZiNI5LasnyknOh/sFwnk9OhNBPNiZav+briQGM/Fsy+YJiOo2ZtKr1Y/S1j7njdm+IC3m4mMET1ZpyB4P6TYD63eE7llBGetC+KtlPSH6brw6I+cwI0V2iwVp8oqwM+LkQUTDCopW2q3dp+vqRnKlL4MPDqmtBP2dVBnoba+dG+xC5mRljHPEolBqBJ2P5VUbDabTNLUvuyPEbBT940ItIlPuRRr8I93rtGA2tiOaISWGnaW4pfC1EgZ3k5t+ggghTpQy8EwxFn2Plyga7suar6v7X6bQmRj9mfiARLCXsOgHqc7N9xBG3PCpA2qVJhXc3sunJpg93z2cgYlBh/7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by DB9PR04MB11696.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:40 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:39 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:17 +0100
Subject: [PATCH v13 07/15] ufs: dwc: Export common clock divider and link
 status helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-7-9c196a0a00a8@oss.nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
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
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=2312;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=57mRVCXFULbF9J3ojzld6XFjdowHTR8TNJWfaDdXHrE=;
 b=yulgTFD7bGCqrWs9LRr9gW7d7AqDr/2ZekWDagSWRMiWLOvVIiM4g2DdRjmAZn2E/l2HPT9gf
 OT6GcO7PFhxAQwLoFjZPbGVk0HE/WS16RXt4wo6qSXBuTV4akD6hQiu
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P189CA0038.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::10) To MIYPR04MB12551.eurprd04.prod.outlook.com
 (2603:10a6:290:78::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|DB9PR04MB11696:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1695ccdf-81cf-424c-bb7a-35de3411e5ad
request-id: db5a05c7-dacc-41a9-22b1-08df576af4eb
X-MS-Office365-Filtering-Correlation-Id: db5a05c7-dacc-41a9-22b1-08df576af4eb
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|19092799006|366016|23010399003|376014|921020|10067099003|261102130727099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|22082099003|11063799006|18002099003|6133799003|261021123027099003;
X-Microsoft-Antispam-Message-Info: vnx8uBMEipwPqqjO9BXxIg7WeVc75ZFf9dHJACCGMFxUE12RFVXMt8S8hyHy2ZrqXQwCNgX3Tr9U6b1HYnLD+M2Ci9fMXKG4ju1koNcSsXMkXMdu9gjRQxW/58WUMPh7bkJ+SNcE7WOuQ1LETnln1+ub9mBTPhjSh7uJM+YhyMzI2Df2SE6WufR+vdfQWZ85z3YA/j0HL6O/HK4sG2bMIIpw6VoYAJe/zDccC+dkJVg1KaTsoYVsru+cR1v6W2iAUraL/G1pWJxpbqQ77TpbOM1sRdgEExOP+D0VWvgb+6PawIcym4oeQTc6uUm+BeMPSJ4+GmOfBqR1yQF0y3hrSny6MsnrGag0M6bQxy4ibi5lhwrf/lbLLEDTIlcfoE4MwU3VgcR5mbNuat8MVItLSPuIppfWmK/wovh/3tHXLGqUkeTX4X4VNLRImF74sN/jk7WuTtX7JOR7zX75wy0mZzxEljkvF085kVEgrMw4vO1lzI9UB7km4v5KP+cnxi6tD9e2bIJO644UXELlwrZB7I2D+vFc/EpSZvAhz9pSfCqBwUr3TkAM0C8E9iGChlXCXE6zQU95oFAK65FG2wFdK92aGvDkQLf945Vb2DFtgViLyDcM92auZrDB21zjRRQhBmwjZhje6qFlkQqJar0PUww3WWu0xe7NE+JXdiuWYvlfyItRElpO/+ejxwRSD5ta8/2iKdRxsNuScGxEdA9I1w==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(19092799006)(366016)(23010399003)(376014)(921020)(10067099003)(261102130727099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(22082099003)(11063799006)(18002099003)(6133799003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFAzeWlDc1daelRFa3Y2UTRkeEsrZjcva3BQR2gveUdqN3BqUHFSVHpCdk55?=
 =?utf-8?B?RTZVUnlLNWFXTzBEM0g4TEUvMVlmWGRKd2xMcXkzUi9ZRE5GN0NZZjBQdVlB?=
 =?utf-8?B?SGhCME9PVDRKUlVlejZzK0MyMUZMSkQyRXZ6M2lJSUVZZXlkcEVRQm4vblp5?=
 =?utf-8?B?ZUtBSzVjSlFIZmV1V014UHFieGlWa0hsOWR1cm14VkRBN25RenJsY0Q0K0p5?=
 =?utf-8?B?Z1FKM2N1ckxYcy8wdUkvTWI0WFg3Uk45V045YWhJb3hkSjVOSEJHU0gwWDRM?=
 =?utf-8?B?WjF5aTFoWFJrcjUwbUtEYk9OK2RKaVJiOEZOdFVkQ21XdDVDZTFGcHo2U3Iy?=
 =?utf-8?B?Y3Y5QzV3NVVOTGxGQk9kNlZQc1Q0a1R2VnYvMHIzQ0FNV0xuRURSRmFPanVo?=
 =?utf-8?B?QzJVcjlrR01pSkhGQmNPYUFwc0tXRXZtd0d6cXpCalpFdGhRK1YrSkhvWDJQ?=
 =?utf-8?B?M0pGUXFCVmtOSHozMmM3cWk2K2ZVWVliYzFXbkxKakxRdEtaNEQwUXFTL2Nm?=
 =?utf-8?B?bnVLOGpDU2dCVmpyZElYRnhlMmZPM2pVV1JRa3NIUUtOcGdNNCtkV3NuQisy?=
 =?utf-8?B?dXVLK3h6RGJYckxicW1OaDFkK2oxMzF4YUw2UlIzd3Zmd1AzUmdCQW9BRmdT?=
 =?utf-8?B?TUVVeEdScGRGL05OdVNkZ0xxMG9meEJaMVh4WDBjT0Rrb3ExK05reGJkcURQ?=
 =?utf-8?B?bitWUzdpYlVIN05iZVQyRFBzSGdOS3FydGJ5YkJhREtCdG54TytWd0J1dUt6?=
 =?utf-8?B?TDFpRHpiRFlQRTd3N3hwMHJTWllPNGZhd05HODAvWmU5aVRBbDdVbVZIUENH?=
 =?utf-8?B?ZVRVUHJDREFCbzZacFRzamVOSW9hL1RtRWRaVjlTT0NLUVdSdmdPOVZCWGE3?=
 =?utf-8?B?UFdJSEZUS25YbkkwTzlCWXRqY3ROa3JUN2lneG1LbjljVGRSUFpXa2tTdmg5?=
 =?utf-8?B?dHNuWjRtM2Fnb2pOdWp1MUxNY0puKzM0S1dFUnkzKzkrY1VvT0RNTG1CYThJ?=
 =?utf-8?B?bUlRanE2TXAzSlFyR1BET2JuZVlMaUU1anQ1RUhrZ3p6TFhSdHVETjY1cUR0?=
 =?utf-8?B?L3VLVTNyaG9hcWtqTmZMcUJMM3dRVmZVZTBMM3ZUMGN5b1I4YTdCWkhOWDdB?=
 =?utf-8?B?Q0k3OXB0TE1hVVJSeXdSS1dhWTh4UkdhK2xVVG9tcWE3NnlpbVJBVEVtK1J4?=
 =?utf-8?B?Y3N4MHZvUFVPVUJzTFBvbStFbkdRZlpva0Vna1kyVTJRRDFNdkpGUHNqeXBp?=
 =?utf-8?B?UklyTnNGMEdOcXZNbnFQbXRNMURKdFQ4K0Z6a1FyRUtOanh4RWE0Z2REejRI?=
 =?utf-8?B?ME4ySm9NRHF4RlNmbjdSNGZnbC81cU9Dak1mQ2VtNG5PWVJSK3FQU1JMT21N?=
 =?utf-8?B?dCtYRnZ5SDRZSnQ5b3AvcCtKamZrVE1iRzRsWkloQngxeEw3dFJ1NHJrSjRC?=
 =?utf-8?B?UXZLdXBTZUlrc2hxWkFQVW5yWFJ2aTBsM0xSNDFKaVF4eUJkblNseGNQaktH?=
 =?utf-8?B?blhBd3dMcHVDZFRrY3lSb0R0UFVrSjNzdHh1cE5aR1htVDZ0STA1bEpCaHpj?=
 =?utf-8?B?eFVhZk9kUHdQKzJXUUV1M0xyaDlIdWZUWHRkUlJKcjJHN203aUdjYi92ZVYz?=
 =?utf-8?B?dmE1SWYyWlVpNitFOTZFeVduYm9LVHFvQ0dsKzdhRnRmaDJQRnMvbmY0L2hY?=
 =?utf-8?B?U2NRdlN3RHlkSFB6MlE4NUZ3WUluTDRYeU9lWmNicnZCT1d4SnltYkxHdVVL?=
 =?utf-8?B?amRQbGxrNVNlbjVCd3RLWTFrSlVtS0ZsbmF6UVY1RGEzMWo2L25SOE0wWjM0?=
 =?utf-8?B?Z1Y4cWF1dG82UDgzWkVUaEtXalBzMWsyd3FyRWZ5Mzc1aG9aZ0NpaTFVZlFP?=
 =?utf-8?B?UkRMV1liVkNjV2ZQODJmdzMySEhDZ0ZkSjEyamRjKzFJT2JkMWZjNVM1NGNs?=
 =?utf-8?B?ZU1GZ1hsbEJNTGNlZjN3eXQ1M00yMHdNanRNRUhLZW50dDJzcTFZMXVRdFR4?=
 =?utf-8?B?bDZlRHdMNU84dlExT01mWmlncHA5ZTNFYW1uSFB2enYxSzFjaGwzMzRPb2tM?=
 =?utf-8?B?M1AzcUtvWWxIbFd6ZkxKeEw3T0kraW9SZkxWSlBoek1pQ1p4cDRRaHNNRE1W?=
 =?utf-8?B?V0szSDljcEpFOC9mUmU5MUdJbW5Hbi9Oc2FSWDUrcWlUYmNuRytnM2VNMUhT?=
 =?utf-8?B?aSt1aFQwUVJ6aExzTGdEOTczeVRLZGxTelVSUE1RQUVYYi9RVGNRSFZoOHFz?=
 =?utf-8?B?cWZEZkVTUkM3dzJUR3p6QjJrVHVTTGpubmdKNzUxdENaeVFLVVJieEVNVWFo?=
 =?utf-8?B?QmQrQkZhenpQbjFHVy81R3JIOUlFRThOb2Q0NWlJMWExMkROWGJVT0xGKzBq?=
 =?utf-8?Q?VJUgTDbbIanlGJiU=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db5a05c7-dacc-41a9-22b1-08df576af4eb
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:39.7745
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v0GdNEx16siO67eNbkEX2cQUCYUewOZP009heeJtjq6naWok2GckcCeacrWv1MrWmf33E98PoJF6PQdRakOFuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB11696
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094145_112849_E8D49CF8 
X-CRM114-Status: GOOD (  10.52  )
X-Spam-Score: -0.0 (/)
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

Make ufshcd_dwc_program_clk_div() and ufshcd_dwc_link_is_up() available to
DWC-based platform glue drivers. These helpers are needed by platform
drivers that must program the controller HCLK divider and verify link state
during their vendor-specific initialization flows.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/ufs/host/ufshcd-dwc.c | 6 ++++--
 drivers/ufs/host/ufshcd-dwc.h | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index 37876e863672..a8c3d9b47de8 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -39,10 +39,11 @@ EXPORT_SYMBOL(ufshcd_dwc_dme_set_attrs);
  * @divider_val: clock divider value to be programmed
  *
  */
-static void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val)
+void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val)
 {
 	ufshcd_writel(hba, divider_val, DWC_UFS_REG_HCLKDIV);
 }
+EXPORT_SYMBOL(ufshcd_dwc_program_clk_div);
 
 /**
  * ufshcd_dwc_link_is_up() - check if link is up.
@@ -50,7 +51,7 @@ static void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val)
  *
  * Return: 0 on success, a negative errno value on failure.
  */
-static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
+int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 {
 	u32 dme_result = 0;
 	int ret;
@@ -66,6 +67,7 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 
 	return -ENOLINK;
 }
+EXPORT_SYMBOL(ufshcd_dwc_link_is_up);
 
 /**
  * ufshcd_dwc_connection_setup() - configure unipro attributes.
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index d8673cd54d4c..53b523ef59df 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -47,4 +47,6 @@ int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,
 				const struct ufshcd_dme_attr_val *v, int n);
 int ufshcd_dwc_phy_reg_write(struct ufs_hba *hba, u32 addr, u32 val);
 int ufshcd_dwc_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val);
+int ufshcd_dwc_link_is_up(struct ufs_hba *hba);
+void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val);
 #endif /* End of Header */

-- 
2.43.0


