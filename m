Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954CE606A682
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 08:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqc2kCho;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wdxUKimW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7niWjhYQGJvaNabNpaX07//NfZLI6ur9bBxxM489WN8=; b=eqc2kChoD8kAdiz+wOqOegIm8/
	b9pm+RS+OT049I5UAKDOFC4Ixbe2WagwKDOb9i2tDk/jQr10qN4vOE6B2zbatsco9ZXl3QUgbOe5o
	IUQ/I3QybGkdRzXEnBPXfD80R2Qf2yFnV/GmO6e6q4Jh7sCVKzMu3k/zJJm99jbJNP+aAgO2dQvjC
	lBhFur46/Qt0lk5/H+1vl7LMBOjr9oEvBr0b/1qtl4BkVtQ23r3CtDxXnHBshw90gn8VJhu5gO4R6
	ZJYjCg5ST51O9iGNqLaTw2k/n2L48qM8kuMm5+L126h0wm+mYSks/HzPd7JHHXJvyucn2Byomljy+
	tV4Pkizg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOm4-0000000H9vY-0q0F;
	Fri, 04 Dec 2026 08:36:12 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOlr-0000000H9lO-2bj9;
	Fri, 04 Dec 2026 08:36:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UKw/x83/6dthKjQOOMATVWv2+yuvUHgQ+YgNsARlI/cs/I8pL2m8QDSGxduLX6B4TM1QdRPQYtuf9Srg95pZKyfTtuIFx88xxqb6G3RvgzZf+BLg0T4rrRzwS4mQo5bfS/bkhqXHsqLM4lF9Fl7oqdqpxKrASECMPoRCFQ8dQDD+E1/0DAJZpamzqpp5dDfF37sF43XA3CSv5JHlnY2qu63JxkAVXg3bG31E/SHZqlrWXKdVtGrPkafd9YG+GAT2vrD5HPP+Fr9G6lySWLwaCJ+n7P68wtUiPbfdMC5EscHjd3mJEYiyUdeM5SgLPo8towAlrhxBwN8STTNXDmM3mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7niWjhYQGJvaNabNpaX07//NfZLI6ur9bBxxM489WN8=;
 b=X2Rk8uvJ+h+BymjliE44V70mnsWn/jMemsUPyOttlh+HLMgg2JEt4J6JpXQtH/I+7n2SldYbYX2py4JNKm52E0qNgqRjRNkpMuQ4RTWFuNx3heC8e7N0aSDAt+DwTXKsdMF9dTFjRMTtOCMd8ul42/FBoWH4jtk6aDMQMBaFzIZBTDmNZ4D6zwq9OrTSxI96o2WAsymR6gE9Ybrhq4eYINXZuJxTG0iqMGx1MmJuma/eWSkZ5W040H42DpgXN8ncysQpw0pMooOch3q6fUthmqhP1TAywjP6MaY9k9R+uj4KsBzzCkk6AQ1vKQgZtFLPV5Fnh2x+ARZRiBucAFtLmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7niWjhYQGJvaNabNpaX07//NfZLI6ur9bBxxM489WN8=;
 b=wdxUKimWTaAEKIyASeekPq2Zoqz7ahusY5q4R+gW9CQt8y+Qk3WeKf32zqnj9FLXGohMRpqoSOd7wbmFCwaKo3QYa/i8KFqtVo0joVvbUYxZF6/v1Zu9qZQWTF5EeZqZDDhjSyxeAMXp3iZ+WuMjtW6ns6kiFD4mrI8U5bCW3kWbT1/Mg1zP/ilPvHknmI8ijWh8h1/T76pWkbz4RyhDzj5g4BMS4gfJSr4xdPTmgwyoFzuhIbe91R7O96WMmI5/msKDflC8qDD6tdi6TE6T6A3hucBw3XPVYd7gynUDnS25tczemAxzRFXTMvscNFE6blCT6laLn+AgNE2OB0yp5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by PA4PR04MB9640.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:35:52 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:52 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:13 +0100
Subject: [PATCH v12 04/14] ufs: unipro: Add TX/RX FSM state attributes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-4-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373341; l=5904;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=1vf7QxwoWXCExG0CShyMP6jW61tVMWQQriyQ9apC0qY=;
 b=5ezb92bRgEXhztrsNNx+TuJXFfuIm585W+ejOTQ0GEtMSGRm/jP9VHoTDZ2KHzNoYIYlZrc9g
 gY92OsRiVo/Bue2XfiF4dddJqV4eLF0Bw1JFlfac3F0ykmYtYvwi4EJ
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0031.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::15) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|PA4PR04MB9640:EE_
X-MS-PublicTrafficType: Email
client-request-id: f3f2b22f-8bf5-4b67-a12e-6d0241497861
request-id: bccbba2a-c311-4df1-cef8-08df51e19b25
X-MS-Office365-Filtering-Correlation-Id: bccbba2a-c311-4df1-cef8-08df51e19b25
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|366016|1800799024|11063799006|261009223027099003|6133799003|22082099003|18002099003|921020|261102123227099003|56012099006|10067099003|261021121427099003|261028144727099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: EWF9AAy1VndotOoxnvGpwL7sHPoNroGhC3FIWx4D90HiYsxSafBQFvoQGhBa4A3udchnmxboVsej7LntTLkLvjh6/atqbJLVn/2RjZ/nEULMQd37dsXAkOVk7BmENNLMVup1MoNuGwDkOdi5GV7z+o1pa3CpwDo7Bh35rYjlw/g+N/Y2vnoqXAKQD0nnD1rE71d1HJFPkTwYJflC67yky3Sd7PvGaNONGvfOYIeCx8MWMd9h0RpBISvXBvnYgOLfbKwEpOFDDMgupIswzLYmsacGqXJAFYMurj5d59VY5YShXEUi3ZTmdoVSVBvCnn+WIHgdpIkU/u+4JIJ9bjcOlRI66XUODph/8Yg7qGuhP0dWhZ/3yhrEtxUOp7YBMM1iAtITQ2Dp/gyqaEBs6q9ZhjJSIQADArKk7rGN02RAZGvq62Ae8jIi0nf201wlyLBJJ8E87Cig/d+5TjuJrkdcd6/aU4hDlatHdIBFGHJc1p9m3b22EDHqOUfVpTf5sZpXgXVLlIXUlbWmtILp2cyOHgggiy7ludjCcBRtgkYbuDgALhGvMvj1vruG7wDKWsnVI4OWAEt3R1cPKBeC3m+gGOi4Pnaqh5N2m0ZWPyl7ORmm+0gxhJecvfKyZ7vwaBHvX+QqOjGmPcsQ9HfCBZSkEA9EndvLhVbHHDBNZpObWevp56A7pkBqq10y+uqkwRVRPMBNWhL8VGgmKzIk1IDyhw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(921020)(261102123227099003)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OTY2M0FBRmduczViZHFyTGpaSkwvWkg5b211WVVSWTltNzF6bGVuQUZWNUFT?=
 =?utf-8?B?SUJQUEVvY2tGeUNTSXUwRFkwY2tPd240M2JWWkh3NTcvV09DK2h1WUE0RWdP?=
 =?utf-8?B?ak9lK2k1UHpPQ3YvNHUxTTBTNEFhOXZYQ0c0OVNyOXdPZWk5WlZIVUppSmtu?=
 =?utf-8?B?MHJ4YVFSSjJTZ0lNOXpOdW9QMUdBd2tJMGUwUHlsMHJGSGNWbDExbUpHQWFj?=
 =?utf-8?B?clI3NG5GWFpXeDlHV2xwdFkzTnBxS3RjRVB5dFpGMGovMmorbE9hK0Iwb25S?=
 =?utf-8?B?d1ZGU3Fyd1J0dU1tU2p0elF6NkE4ZFZCYnYxRlNHNk1TYS9PYnYzN3M2Uktr?=
 =?utf-8?B?cmNsQ3VIVTlZQjZSSkp3RGo5Y3ptOVNOQzg4WURBYm9wVTNPMHRkMjBEU1Q0?=
 =?utf-8?B?U2hIR0NpcTJJcGI5QjVaRkZ6cVdINHNUNUttS2F5cWNtZ2k5WEpxbzFqaFd0?=
 =?utf-8?B?WWtESFhDM1FwTnA5NEIyS1NMZVd4ODdOb3dzNXluczJLdWlheTFxWDJYMEtP?=
 =?utf-8?B?NzYxTUNuVnNpZ0N5TU53MG16K2szN2M5aDQ0M0R0YzlrVm4vSHlwVzhvY1Bl?=
 =?utf-8?B?M1REa3hudER4bko3a1VxdzJ2YXIzUWliV3c2L3lGanoyOGRoQVFMTHpPNlBz?=
 =?utf-8?B?a0VNR1FDNzZXdW95Vm9NUEZuQTROV0N3anR2d0lETC8zSmc5cXlyOEp1Y2pi?=
 =?utf-8?B?U0RLa1crZ1ZNUy9yTUdkcWZ0Vk53T21DNDFkamM0UFlvRC9QTVhybW5MQ05R?=
 =?utf-8?B?amw1ZFR5RUhPMHpYdjF6aGxzQnBIYXVQaGtQeWdNbzZqcHh4THQxQXE2Z3BX?=
 =?utf-8?B?NFJubTBHUFdPRUhlb08xK3ZsY3JjYzE4d0ZoMnVxU0dlYTRIcmRvUFBQY0J1?=
 =?utf-8?B?NkhlRURGa3hPcXlMeGQyN1lsT2YzaSt6cWE4c2pNVHY4YlZOREl6RGpoQmY5?=
 =?utf-8?B?OThERENoaG9Wa0pRbnRVM1JhdFZiWVhrNEVUTzdIeUcydWJ4TEFJRVRsbGpv?=
 =?utf-8?B?T0VENFVNdGo2bWs0MEFwR2xENkVxLzNCcDFHYVVJUEh0RW9jUk5CTFhYdlVV?=
 =?utf-8?B?Wk1CR0ttSEdjc2x2TnZ2U040QVpsOXpBWGlhenZaTUdyRnVBNWlOQmNwTVQx?=
 =?utf-8?B?SWlEbm11N2VDL2ZHS2NVSHRzeHFSQ0NHOU5EYkhrRVZxVHJpYW1VbTJiRDIx?=
 =?utf-8?B?QVY1ZTY5cU9QNU5uZlorVzYxdWZSaWFDMmRwTDQ1TllYaVRqVGNDUkpJaHM5?=
 =?utf-8?B?elVLZ3BtV3pITkxYVzFxdUpMczd6ZE5LNmRCSGRDM2FzSjFGOUp2ZWYvWk5T?=
 =?utf-8?B?MG04MmZPUTNBbER1MnhFd0luU1A1VmRlRHZ5S1oyR3lwTmNiWXpLSm1wODVx?=
 =?utf-8?B?WGtvUHplUGpwRVV6a1N6MFpOUTFRWlhscWhTT3V3eUNLSEo1VHNjb1J6SGJS?=
 =?utf-8?B?MlFmV05ReFUvMkxPN1ZqZnEzczROZlNlWXErMUFpT3RPU2xUL3o0R3cxZlMx?=
 =?utf-8?B?b2hKQ0padCtRNzc5cUlQTnIyc0pXZVJvZkJUYjRTTjk3ZU9zT3BhbzB0K3pP?=
 =?utf-8?B?eVFDdWZBU2Z3dElDbWpEN3dubnFVUUhUbmsxRlNJYTBaSm9saVQrS3k4Qm1p?=
 =?utf-8?B?bGdUdFIvdWRjR0JyNHNRQnFSQVlZb2dlM01CVzhjY1VzNlZJY0pnbnZVSkRl?=
 =?utf-8?B?Z3dNUmpvT0ViT251UlNncUdtNVRUL2Ntdm01cWNycjI5T1Z0bzBwMThuUXNT?=
 =?utf-8?B?SDVwUGx5YnBJZ3JrTEJaTnN2Rnh3ZmhoNHlOa1pMek0yR2NoL0NYSUphL0VL?=
 =?utf-8?B?YW9pVXByV3lzcGJDTWp3eGVpSnIzaGNWSm5oQlRac256KzJiWTRWQmhsbGtC?=
 =?utf-8?B?dnlPYmcxNjlpTU1SeFY5UEVQWGluMmUxYjQzaFVMR3ViczdXWjRBOVpSRTZh?=
 =?utf-8?B?NlljZndTRGdnL2U3WEVuYkdnRUJGUWdWSlBuN0pyaXhocFRRUlNGaURnNkZH?=
 =?utf-8?B?aHBvYzhYQ2lpbTlCRUpVRXIvbVJsRTI2OEJnN2drSERGRmJYcVV5SDZXbUpL?=
 =?utf-8?B?RVVkNE9ueGtEVm51Y2ZyZDVwZjY3TzJRdklrRlFYOUhWQjBFN09FRmR5YkdF?=
 =?utf-8?B?OWdKOVVhSXNKczJIVUpMeGxvUi9oMTQ5SGlFYUhyYW5wTFZFWWZvVElMVENP?=
 =?utf-8?B?QUtMeVVER1ZJMnV4R2pvWGl1aUZRaXJNcEdTa1E0aDd1amVPaGlUSS9NaHpH?=
 =?utf-8?B?aVRsck5uZ0VwZUFha09kZkowaDJlaWxOTStTQ3VXb3dIZHIwTDVnQnZicjhh?=
 =?utf-8?B?ODRsaktNdi9zY3Z6dGRWNFBwMFh3aUxRSmpud0FqNXIrNENqUFR3NS9QdjFN?=
 =?utf-8?Q?QSNulPT3TmJnlf64=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bccbba2a-c311-4df1-cef8-08df51e19b25
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:52.3144
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bFVXnmXQQhEYlHzlCcSlc1lrHJ5WMrdRUwHXpmyjPBp2Ep2x7+2IcOQbkNVBygysqAyugQ7xSJUYanFWN5Lo9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9640
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003602_823343_45353202 
X-CRM114-Status: GOOD (  14.35  )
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

Add TX_FSM_STATE and RX_FSM_STATE to include/ufs/unipro.h, as these are
UniPro M-PHY attribute definitions rather than host controller specific
ones.

Remove the duplicated local definitions from the HiSilicon, Qualcomm and
DesignWare UFS headers, and update the HiSilicon, Qualcomm and AMD Versal2
users accordingly.

This also prepares for using these definitions in a subsequent commit.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/host/ufs-amd-versal2.c | 4 ++--
 drivers/ufs/host/ufs-hisi.c        | 8 ++++----
 drivers/ufs/host/ufs-hisi.h        | 5 -----
 drivers/ufs/host/ufs-qcom.c        | 4 ++--
 drivers/ufs/host/ufs-qcom.h        | 1 -
 drivers/ufs/host/ufshcd-dwc.h      | 4 ----
 include/ufs/unipro.h               | 2 ++
 7 files changed, 10 insertions(+), 18 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 3469e49df133..45403c2a9b05 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -112,7 +112,7 @@ static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 		u32 time_left, mibsel;
 
 		time_left = TIMEOUT_MICROSEC;
-		mibsel = UIC_ARG_MIB_SEL(MTX_FSM_STATE, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(offset));
+		mibsel = UIC_ARG_MIB_SEL(TX_FSM_STATE, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(offset));
 		do {
 			ret = ufshcd_dme_get(hba, mibsel, &reg);
 			if (ret)
@@ -132,7 +132,7 @@ static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 		}
 
 		time_left = TIMEOUT_MICROSEC;
-		mibsel = UIC_ARG_MIB_SEL(MRX_FSM_STATE, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(offset));
+		mibsel = UIC_ARG_MIB_SEL(RX_FSM_STATE, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(offset));
 		do {
 			ret = ufshcd_dme_get(hba, mibsel, &reg);
 			if (ret)
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index d3fd340f2dd1..3e3d44ee0c14 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -30,10 +30,10 @@ static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
 	unsigned long timeout = jiffies + msecs_to_jiffies(HBRN8_POLL_TOUT_MS);
 
 	do {
-		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 0),
+		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(TX_FSM_STATE, 0),
 				      &tx_fsm_val_0);
 		err |= ufshcd_dme_get(hba,
-		    UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 1), &tx_fsm_val_1);
+		    UIC_ARG_MIB_SEL(TX_FSM_STATE, 1), &tx_fsm_val_1);
 		if (err || (tx_fsm_val_0 == UFS_TX_STATE_HIBERN8 &&
 			tx_fsm_val_1 == UFS_TX_STATE_HIBERN8))
 			break;
@@ -47,10 +47,10 @@ static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
 	 * check the state again.
 	 */
 	if (time_after(jiffies, timeout)) {
-		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 0),
+		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(TX_FSM_STATE, 0),
 				     &tx_fsm_val_0);
 		err |= ufshcd_dme_get(hba,
-		 UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 1), &tx_fsm_val_1);
+		 UIC_ARG_MIB_SEL(TX_FSM_STATE, 1), &tx_fsm_val_1);
 	}
 
 	if (err) {
diff --git a/drivers/ufs/host/ufs-hisi.h b/drivers/ufs/host/ufs-hisi.h
index 6af6a268458d..08dccfbec404 100644
--- a/drivers/ufs/host/ufs-hisi.h
+++ b/drivers/ufs/host/ufs-hisi.h
@@ -39,11 +39,6 @@
 #define MASK_UFS_DEVICE_RESET		(0x1 << 16)
 #define BIT_UFS_DEVICE_RESET		(0x1)
 
-/*
- * M-TX Configuration Attributes for Hixxxx
- */
-#define MPHY_TX_FSM_STATE	0x41
-
 /*
  * Hixxxx UFS HC specific Registers
  */
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 31ea7b294a42..a96ac35994de 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -421,7 +421,7 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 
 	do {
 		err = ufshcd_dme_get(hba,
-				UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
+				UIC_ARG_MIB_SEL(TX_FSM_STATE,
 					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
 				&tx_fsm_val);
 		if (err || tx_fsm_val == UFS_TX_STATE_HIBERN8)
@@ -437,7 +437,7 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 	 */
 	if (time_after(jiffies, timeout))
 		err = ufshcd_dme_get(hba,
-				UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
+				UIC_ARG_MIB_SEL(TX_FSM_STATE,
 					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
 				&tx_fsm_val);
 
diff --git a/drivers/ufs/host/ufs-qcom.h b/drivers/ufs/host/ufs-qcom.h
index 1bda960c1d87..0b062cf912c5 100644
--- a/drivers/ufs/host/ufs-qcom.h
+++ b/drivers/ufs/host/ufs-qcom.h
@@ -10,7 +10,6 @@
 #include <soc/qcom/ice.h>
 #include <ufs/ufshcd.h>
 
-#define MPHY_TX_FSM_STATE       0x41
 #define HBRN8_POLL_TOUT_MS      100
 #define DEFAULT_CLK_RATE_HZ     1000000
 #define MAX_SUPP_MAC		64
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index a5e40e7604a1..0406f2bb576b 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -27,10 +27,6 @@
 
 #define CBREFREFCLK_GATE_OVR_EN		BIT(7)
 
-/* M-PHY Attributes */
-#define MTX_FSM_STATE		0x41
-#define MRX_FSM_STATE		0xC1
-
 /* M-PHY registers */
 #define RX_OVRD_IN_1(n)		(0x3006 + ((n) * 0x100))
 #define RX_PCS_OUT(n)		(0x300F + ((n) * 0x100))
diff --git a/include/ufs/unipro.h b/include/ufs/unipro.h
index 16b2051f7241..7adba11f4700 100644
--- a/include/ufs/unipro.h
+++ b/include/ufs/unipro.h
@@ -34,6 +34,7 @@
 #define TX_PWM_G6_G7_SYNC_LENGTH		0x0034
 #define TX_HS_DEEMPHASIS_SETTING		0x0037
 #define TX_HS_PRESHOOT_SETTING			0x003B
+#define TX_FSM_STATE				0x0041
 #define TX_REFCLKFREQ				0x00EB
 #define TX_CFGCLKFREQVAL			0x00EC
 #define	CFGEXTRATTR				0x00F0
@@ -72,6 +73,7 @@
 #define CFGRXCDR8				0x00BA
 #define CFGRXOVR8				0x00BD
 #define CFGRXOVR6				0x00BF
+#define RX_FSM_STATE				0x00C1
 #define RX_FOM					0x00C2
 #define RXDIRECTCTRL2				0x00C7
 #define CFGRXOVR4				0x00E9

-- 
2.43.0


