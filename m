Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73AA606A690
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2CHb/AU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=iagerb0c;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d99Bzdci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=; b=a2CHb/AUeMLAQF9eWGTFWAExou
	QGUhlmT4pte0N0oTDLCI2eJ3lXEtGVLOV/CurzI9Bg+GQbvBZ64hvIHzTI3QP2RVn6aRPjHXUEOK+
	I2JQ4feYTngzOmx7BLhfTfO2XEULvU8Z3QFFgSy97R4neAOmPXxFcZv252/FjC3AOS0zoZHtXE3bg
	WdH069IiPROnbHVKLeMxN+W/sAu2iS4sKaz+arWic5CflGzBvwUSZip+FrTpiXNUU4dBrvDgmaFDX
	AZNWFvv5ri/gNgQ+xDFa9uBywErlMXXLCmSPVZTDE6VXXUHrBhxDxE8BBnkt5g8D1cLDxrNvnv1Ez
	AWXzEciw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx95-00000000HxZ-0mUa;
	Fri, 11 Dec 2026 09:42:31 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8Y-00000000H0X-2mJy;
	Fri, 11 Dec 2026 09:41:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=MIME-Version:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=; b=iagerb0cSrYVXAJviLnq6OrV51
	QIBwzO4QwScOv5AAvMQ1oxaIaFi3WUClCjuAuOmJwUiEuvzvZ0zOC8dsgmsPV1A58slXwcBAcJXV6
	CdRdACw+G1GMz+XOuuu6hXTsW+557vO7cWUxu9ALAXgkYIpqEfHoXq6gWJPFn07TG0HSiUSGBg+t9
	8qSndbRYAiKrzQ3uZ6j14Y6ATUnOFnVJwLRd2Klmj9Yi9J7Q62Lx79GX1Zz41zfjPcP7rwrS1ZaqI
	SO2E4Ke8smQM7cTEU6xTgu22p6Hl9fEx32wzfp/SEe/eHLeETNP5GFCApDuhhz7/tLiw/iv9NnF6M
	TkPVSNIg==;
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8V-0000000CsYR-2YTy;
	Fri, 11 Dec 2026 09:41:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RviNRUzfZpErNJ4dwETo39p9UPjDLibAdbDdyKF4WpudkohzynKLJfSJ1BX1FnXjnBIy0o4MRzGUufxwwXjB+wkblk3SdT0Xo8bow0+gJUbborKVkKHBRQYe/Bo0cWh/6txLGxdm2vPPKAfknQF4bj2bZNBup1yrGC0xJ1nd1ha9HrYqRTVs17MDpxIMVqTiJs+tjxffKAZvhXdbD0bTlVzenxRT4sN6cGgGcS84dY36VGLYBVNOIpC6PVLjc5yrnsgEKxbnorz82LuOLAJ5Au6bQxhhXvJAN0c6xy4tQ8MkpD0Zie4nvFY6S5K3G+INbe/TZf7v0F3K6tUhBGdOCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=;
 b=hxAKyiQ7s5sGTEuiMBaa6zxn9d8pj8YGCYXZiuSGl25/NwrSG021VLqQI2h/jm/2bXGSKVM0MbRjhE4Tnmw0wz3uamKDeqmYV3zheTLUPnruzN7UVM1lXKPRnhBVghsVbovoRBvsbYAe1xSU0ydzBrLcoHHd4Zi54g0eImu4eIfwfHrdHl1cNmSHfL2eSIAZ9TuiHltLopJKbKgOLLkWr1blrINGFoPsNWw9rYinw1AlgPSS6fsFTdUlNr08/7cW+khoZvV/+p2nRoPKbtrkTSaN45t6zPCrsvrgXmBpeHQxoRJIRFtsJZ8ss0TUxCro9IcVYnHbeJphudOEc+sNRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=;
 b=d99BzdciZWO0+Wy+2OCTzern6l94Ty2lKiqsbzUDvOYoHADDr8VFev0v8VcNBwdmE9n6ifwy8Gnq2eT5iznDjfoL3QkCJS2xNklizpMDV1Qn0bPSuNzEfqwohHzI48qQQoViLPD0QXqp5PzbY30TusZJr3jBBm2Vx1IapVQU+F5LQcaJgGcaHDfjrQ9LqDtjzTm/W1d+g/udY/r9d5CoAn3pqT5zww081sI1niyUnj6EEGLOGyvMTtOAaBMt7Y//ZIiqew2+vgArq1+aakybXt2iE3vE0EUUNpQCP39HJzj1KHryCP3L4qIfvpWOa6TPwyYWn/DfgctZdnCns2m3MA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by AS4PR04MB9434.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:49 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:49 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:23 +0100
Subject: [PATCH v13 13/15] dt-bindings: ufs: Add NXP S32N79 UFS host
 controller
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-13-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=1945;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=QIvSLy77wHkf8gl64cCWY013jDD3caLhapZjNq0hoEQ=;
 b=j+IHWJr6C+YsD+ViswVaS9oLAF6y8H4+oERYJSLX4n8cq5v7ArUMI/BS7qeMwbvwx23ABCQSY
 P/7DqwPjB3MApPgCulCzLHPwDZw4EGNj2FUAbvIkO3F60tXDCp3CpnY
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AM6PR10CA0076.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::28) To MIYPR04MB12551.eurprd04.prod.outlook.com
 (2603:10a6:290:78::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|AS4PR04MB9434:EE_
X-MS-PublicTrafficType: Email
client-request-id: 22de9246-0d42-4aa0-bba9-7101afcb00d3
request-id: cf362955-309d-4dd8-e3ee-08df576afac3
X-MS-Office365-Filtering-Correlation-Id: cf362955-309d-4dd8-e3ee-08df576afac3
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|7416014|366016|23010399003|19092799006|22082099003|18002099003|921020|10067099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: +8Kuc2HM+4uMEvDQdaN1RZssKOMxNORqAL9Pq0mfQsKNikldu8L+vZTP7ICCF5E2WS2ITI2300kU1rmSss2yfZnuxcb8T9uODYH29RJwHbzliNT6Yh9dMW4hMQvvfqpRRYIT+ItmtGZNS1jDr5LzS0MktnJtkcEYjlcihBYqgXMgIHgID/YH+/Ex+uTH9yNBOwl2sLqfcdMHuGg8hu1QBelMMlS5BJ6F7sfVxt5OmvVmDPe5HpeuSR//qD7DqbS2v+KHR1dGArC5B5BB2pXIlgKbmlKbz7eb9KRPBdX/g04cdAOAhSUiwnr8LT4dhu0odchJ18WtP/moUo9E5XZ/fFQ/7Q8mZ2M7ZbYsCN1QGwovB9gEvOR9npQ81PeZuqf4gFPmvxFh+QMbcbF+oBzLS61R9o2Tl2y1be1VWM7BMjTQ5/F108IBspt35rDlwHSSXD40nT+a1XXh5Ni/MgQeGoQUYgcMUX8wasLW18+RkSQlP+YEoesnd8jeVm/ONJA4qqd9KSDHkBgWkYlKqZpef7J7AZZl+5AZpVraozfLFVPB9bT2djxyGkRs3RWKgCWFF7OxJ3hVsAp5bcHuOlAUavbwpGXCyffBPi2lN/aCNOauyw+ypXBCKVzq/1WvqzI49tnLTl41RMgfvhk9jGZp8XRJ8PPudVKWJvpSvJAkUPg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(366016)(23010399003)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y1psd2o0eW9RQ0ZNdEpSTXFPak5OU3JmbnQ5Zk9JcHpVS2RJZmo4SzYzVnpu?=
 =?utf-8?B?SFZQNHdvVW5ycnNRQVdNUThBdHplUWxzcGZXQmZpUUdvOExDVTJvanFSSkhj?=
 =?utf-8?B?VWxPTGpoRjRUaWJ0aHlUbnRTTzdUTG1UOE8vWDkwUHdnM041SGdJbU9yL3Bp?=
 =?utf-8?B?QkxIdDB4SmRsbW4zem1JNVRCS01DN0ZkL3Z5Q2d3WG9yZFVpZDFkTU5CT1hC?=
 =?utf-8?B?RzlUajAxV2xJTm01cm04dENNd1JHNmVmL25wVTlyZzdCNXZJL1FWLzZFaGVM?=
 =?utf-8?B?Z3BGV0llMVhSWUErRHN6amhjUHVNaXMyN3NmNFJmT0RrK2k0NXBJdGxibWlw?=
 =?utf-8?B?UVlJL1U5SzdUVjhnOHNSWHRreWhtOGVVSU1Cd2p2bGJlY0orZGo1SGs2YjFr?=
 =?utf-8?B?dWVCMGZrR2RxSDdLQ1lWQ1hYZWtQTGpycjlySWtkYkhqbnJHTVhBd1BFTjR6?=
 =?utf-8?B?RDBNcjNSNTEzaEE3SExLaDViZWM5SFNBUVkweVpjSWIyUzAzNUtXRUxqdk9B?=
 =?utf-8?B?U25GTDQ0bnNzVnRBSFhiM1pYN3MvNWtDWm5wNHU5SW5PdHRFdWUxQVQ1Mld2?=
 =?utf-8?B?VkRSS0dPYldUQVVuVi9qb3dVeVl0bVJycFJYZFhoOTdiazA0VXFJb0hZNVNQ?=
 =?utf-8?B?SE9hSDlmZitxVFVJRk8zZ3hTRm8rU2dtdW9XaVVWWk1RRlNHM2c2aTRWTjhi?=
 =?utf-8?B?ZlRxakNCRFdKMUFoTnphR1YyblZObytjSW1IejQxeWlsVWpaR3lGN0JpallD?=
 =?utf-8?B?WE01N09pL0lISVhXL1FWeE1tMDI5NFh2SmRQRFZKRFpDNmZqeXZOcG5TS2tU?=
 =?utf-8?B?d0lvMktnY3Qrb3VPcEQrSUUzWGRlYmxPYmg2bjFoMEhkZEJhc2k1RE4wVWd1?=
 =?utf-8?B?YU5aSmYvQmV0d1BPTUhmRzZRbUdWL013dFpVZ2ZKZHgwcUZWWkxUWWZDMzZW?=
 =?utf-8?B?S2J6TkJ4NUlJa3Z3SFl1K3Jub2h1QUp4cTNWWlhnS3g4Z3pEOHRiMm5VODdy?=
 =?utf-8?B?QWdNUks5R3JGR0ZMb3NCTjVVMWdCVGFraWVTWXluRW9XbWRWUllET3BmeXJN?=
 =?utf-8?B?ODNpdE5hTDQrTmU1a2NTWmJRZldSbStzWXZ6M3FWNytuYnVlbmdYcW9pcU94?=
 =?utf-8?B?UmUwQUNvQW9UL2hHa1pTUWVNMEJISEpndThqbGhIYXRtZ1ZabUtuT0ZRN2ZT?=
 =?utf-8?B?eCtranh6bTFWV0JQRnFXdDdTREFXRnBISU55WEloNnUxQndidk1wdW5vL0FR?=
 =?utf-8?B?eWQ1L0tlYXFhdW5rWjl1WXBrUFR3ejgyZHJvbm1oelRzcHdYZWNzaGJSd0VU?=
 =?utf-8?B?MENUSlhmUFk5bkt4SHdPYVl0WlJGMGFkVGphTldTbGZnNjlxMkRoWnZsK0gx?=
 =?utf-8?B?UWRMMkRsYXFDUDgrbzdhUDdDVmpaZVpmY0RLT3JrTitQSVJ0TlhUNEtKejVS?=
 =?utf-8?B?am1jNW1UVytPOEZ5djY0R053U1JnRTJ1Q3BXcGI3aGdIbUR0eHNXOGxCbEE3?=
 =?utf-8?B?cGx6R2tyZForV2x2UGZ0TjM3UmNTYTh0Y1BUb09McmlOaDA0YUU4ZG9yQnFH?=
 =?utf-8?B?R0p3dlRGdDk4b2sxUUFLQzdiMjVCQ2NPTjU2ajZxc045UElDUStvVHVvdWtj?=
 =?utf-8?B?WExDcC80b3RxN3Zqd3FiUmZhKzZ0Q3Q0bTRGOXRpWUM0cHVEaklSRCtuaGdD?=
 =?utf-8?B?UmowZyszTTY1YXFMKzR2QXJoTFJycHZsTnVOTWcrQ2UwSWhzMUM2a1l4bWcx?=
 =?utf-8?B?RGVNU1liNStBZUc4bnBGc1daY2J3WXM3WkJBS3c1N3dlMEFZRnhjOVBPdlJl?=
 =?utf-8?B?MVJKRDgrQnBjb29rSUdnUkI3SzFMSyt6bmxENUdjdVd6a3U0ZlQxQlNQWGtQ?=
 =?utf-8?B?OG5UaU8vS3BXVVVzMTRDNUxVcmVYZFZhQWczU1labUVlUHZPRVFVNWJsVnNH?=
 =?utf-8?B?MEZLMGV6MjlvN00va3J3R2UzSjIwK1FLS3hIbit3clh6ekVtVmlINkhjWkVy?=
 =?utf-8?B?WGZOS2RVbkJUV2VwUUcxWHRBTVRZeEZUUFI3aXIvQ21URGM4c2Q0NStUalBl?=
 =?utf-8?B?a1NENk50amlJRkFPeEd0a1pXNEI5Z3VjRkxLZWJQMTVtUFBGdGVBM1pvT0pv?=
 =?utf-8?B?R0YwcXFaN0lkZ0ZkNGFDUjJ1QXJYTVNzQmlvL1ZITDh0NlhDZVlXMmV3Q1hD?=
 =?utf-8?B?aEg2bkxzTVhvZDI5Znp2cmNOYUxIcCsyTVZaMGRGUFd4Um52SWY5UXNaTjgw?=
 =?utf-8?B?T0NRTGJyZmxBbzlhN0lIMEpKTWF4Z3JrQ1gwMUw1S0tiOFNwZ0QwWHlIVEN1?=
 =?utf-8?B?SE8ycDd4VmptQ1JHdEN3UkFWaUcxajBnZ2QxaUl4TXQ0T1BCdC9sSWx4a0gz?=
 =?utf-8?Q?TO9WVvN2MkZB218w=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf362955-309d-4dd8-e3ee-08df576afac3
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:49.5874
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zeufPARFXt9vn8H6Wha9ytKJ2cNgxBTHVfu/C1djgDi1b6XGf/LYfY0eYJ5ojA3yFk/7K+hN6/3ocppwx5PgHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9434
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094155_693192_E6463174 
X-CRM114-Status: UNSURE (   9.75  )
X-CRM114-Notice: Please train this message.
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
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 .../devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml  | 55 ++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml b/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml
new file mode 100644
index 000000000000..991d71444e05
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
+        clocks = <&clks 0x92>;
+        clock-names = "core";
+        interrupt-parent = <&irqsteer_coss>;
+        interrupts = <211>;
+    };

-- 
2.43.0


