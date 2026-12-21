Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5F3606A332
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gd8MmMab;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=RMHiGpUz;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=YoJvf76g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r9g8bFdSm6CSNc0p509F0uCmQFoDoPfQi63FtqempD8=; b=Gd8MmMab4Xk5exR1TpX9CAmEXN
	vuqE/FFsyC40URfpUXVHPDNKWNouLY22VNOlNnuXrZ9w5kc6tFJe0kJLss0kGa/1Rq6PeC/K5bpvw
	tE6/zbPNdMEXRjeeODIyqzH/5rr6W8ZkIoab7mFx5qR8xZm3JsEO26PQQnV1PMG4Ovg2xjKNfW6OU
	LdS2+nlktE+YrXSJfUvirg74CItcoF2/HV1xdYoZQA+TRQ6vZI2ygUfVuOuRkLYjBjjLpc8fWNEFQ
	tu3MDv4FjGew7QkpLIoEN+mDCfWCASSkUVGtfoCowQ3/hl67HfQ7aIgl6hi+uFJlrYD03edO6Yiiu
	7yHMcv0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcEf-00000007xHT-2aR0;
	Mon, 21 Dec 2026 12:11:25 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcEc-00000007xGY-2ydE;
	Mon, 21 Dec 2026 12:11:24 +0000
X-UUID: a14378fcfd3711f1a36277631523a8d6-20261221
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=r9g8bFdSm6CSNc0p509F0uCmQFoDoPfQi63FtqempD8=;
	b=RMHiGpUzGOqzDWze6CmWs6AhEmOhfxq0PStIrioIABKvNjEWFNOxjUyyIsFKH/L4djzF3AENXBlTpLYkhTestFuND2OElNZVak7Ck922W1K6IRUUY04CG32F2VKFYvuziTMI6RvmnrucZU5uVm8eIweOTtKY8xpE0mpn250CSA4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3cbc2021-546f-4b12-9d11-fc1cc06c8fed,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:ffaf77e1-495c-4f42-b4cf-19191f9f02fe,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a14378fcfd3711f1a36277631523a8d6-20261221
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1796576283; Mon, 21 Dec 2026 05:11:19 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 20:11:17 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 21 Dec 2026 20:11:17 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aMOL93dcJtdBd4NpgLaMMkW3U0zAkV8cNPEsIFgejO937GTG3Gqi+HI4gzkQvHSxygUTTvu/7CkcnvZ5Oqsqv3Y4GxS/Z9QmSq0lyWFSK6OAV2OyaWaCwUXyUKel5Cu4A6W7Inhv9X3mInAcXleg2R3i1U4d0EUnqrKSfVaMujZ04UCWEFmHi9valZnz8uRZjXomMw/GL2in42jyKDYVAY/nvLu/dZocZVGJTgBU/V65EWw27rlY9O+R7eodEbOSmZmiUp/uIPb4AXVkNOnaCfxmMvbTXuNuZo8zMFTM4Dn1CDKrN/TNwvkmmijjHYKIubVElwMizhgQ0tFuwz6bQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r9g8bFdSm6CSNc0p509F0uCmQFoDoPfQi63FtqempD8=;
 b=kVRywMVuOjzcaoYkaKp/4P7ghXi9Ueks19cxMYvZdZR29HZFT2JKvvub60h8LEJl1pcsa9/QwX+gh9mPH/mq0kwcmSvwjrng69loCVwu1I88gOJZJ3BmkewmoVEBNPo0JKBbXIbV5dljcgzUjc1B3dHxDvJz3k0fC7ocNH9z8hN3vGu6g2AJVzrGCCiSjq/PfKw7czy5w/YZNYdiAtRRgcTaFr0PiXmeWovyYTLKSRBymNHfquBNnCD6uR7rOErG58ICDcHmkwi6DNabkIOgEuOot/Dg8h+x9BCOOEdGJQ4uZvysMQKzHqBoKkdHw6uynTBXx1AWD255ydL70uWgaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r9g8bFdSm6CSNc0p509F0uCmQFoDoPfQi63FtqempD8=;
 b=YoJvf76gqMPq6wiPH28/Ew1cGNgh5HglS+ls1Dg8gLLk501PdXgJ2JHsc1wEfjQSjpC46IqNb8b4scb838178ovy0eJQx4hKRdCvt1VEBvd3G4EAZqvVgxviLG64jjCC5W9iziUVTtP/5BSbsD3YQmSdveLa+YNI+++/+Zw8LIo=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by PU5PR03MB567411.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 12:11:14 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%4]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 12:11:14 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"westeri@kernel.org" <westeri@kernel.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "AngeloGioacchino
 Del Regno" <angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v5 03/11] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Topic: [PATCH v5 03/11] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Index: AQHdjrcOqTgqIyc2L02hKCXHA+TSF7dihDYAgATnGoA=
Date: Mon, 21 Dec 2026 12:11:14 +0000
Message-ID: <e308b04dfe9660a68750beb1c29c00b4c2c23c83.camel@mediatek.com>
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
	 <20261218061406.2269472-4-chunfeng.yun@mediatek.com>
	 <686a9d8b-598f-43c9-8a34-e86a453fb9c2@oss.qualcomm.com>
In-Reply-To: <686a9d8b-598f-43c9-8a34-e86a453fb9c2@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|PU5PR03MB567411:EE_
x-ms-publictraffictype: Email
client-request-id: a97da3d4-18ef-4a90-a68d-02589171d51f
request-id: 20744d22-ad82-4210-2d9c-08df5f5b8288
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|18002099003|22082099003|261102123227099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: 6H8ntG/Qi6ShZw1Jq0YzwlQvJ86nCqPWM54lP6mTl1FimiwA57cFFpp2lh//qdwymZTrw2UDo45UQQHRJB2ba1fnp5TNzk/lhRoJ3NxHIzG8Sl9Hi9WU3wcfy2yS+dpNFyDNyvJR8lG0+Tda8i2YwC3M2X/VtvGmYR8mRLF5AuwQFLfVmF19L/tYTiW/o4QdLwJ8FAaBEXxE3OotHSNQRMFE1KeFLTX3zSMnfQKhCTeTpLNjGUEZ7pIugMEf1pxeNJQxyHSg0WR0cBD2AHGkYSfe4p4vkLHKre5uKemXSaWlcsugXktzHcuP6VRuwJ+y/YgFF1wkiTYF5R1MSjsQeXalH18NpxS2IqGjTnWyEM/Lloj+7O4lyXoU8MLT3cn0ooN0THd6w4TzdSxsDYLWRUIGFOXF8HPZ14v/c5ZNw7+Yv80+b0uH7XMl3KKO9parTTslKHJY2PLfRui7w9hhWfD6piMI9Gt1ubCdtXlDIqaxXUDbV8ACBup9drI9mr60v4pOY7uehd+oRnv2Zfir/w3hwD4hcCkg9u0tr56WWMkmHRnnkXjoo2wH5JUs10soHVILEu/svHByTlsUkDEX0SLj9LjlEmyHYh1NJvQKxXpykk+8seaDG1oLV/bv4VzsxKY1sGNd88ST1L3K+BrEr2uNL67VkwRGQIV2sBwZV+Q=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OWFONFdyVFFVanhmUzg2MUdZUGpadE9XUDRPSEF6ZGFvdExDV3ZYRXRXWll1?=
 =?utf-8?B?QjhQQTlKcWFzV1ZZazJYLy9kZ245dmFCb2xqcjlNZHA1ZjhFMXF4a2NYaEZ3?=
 =?utf-8?B?WURGRnNPU2Q2c2w0WGhITVFYYzYyTHpNZXNGdUc5eklXNWhNR01CMVFvWHQv?=
 =?utf-8?B?bjQxeS9raXBhaml5VnhGYWo3OVZTRzQ3bmFuK1d6WTVVbDByOWF5emFiUUhr?=
 =?utf-8?B?bUVCZWdDQ2VzTmhucW5CWi9FZW14dkZBVkpuSEQ4QVFsaG10YSt6SWY3dkFn?=
 =?utf-8?B?d0RUWlp2WERhQ2NsdnZDWWxldlhNTEQxRHU4NXEvRzh3YzRLN3FPSkRPckQ5?=
 =?utf-8?B?RDBJeFdocWtuWktIczZ3aWNlNFV5SVllSkFrMVZNVWJyR3l1S2hzeENyMUxr?=
 =?utf-8?B?U2xUV0NCMW9mKzZQaVBMS1hhK1dQVTBzYkZlb0twQ05seURBN1NFNmJ5VlVR?=
 =?utf-8?B?dGk2MStRbkJsRFIwOGNFY3BGYkpaNE0rN1k1WVBvbmNPTmZwTW92M294Ty95?=
 =?utf-8?B?M2FkdnlQdW9EbjN1QXRadENvQ1B3VjJDSmZDcW9neldxdHIyeVZ6OUJPdlRW?=
 =?utf-8?B?UTZpSllpRmFpcGRJbGtwWVRKbGlEWGhDNmc1TXp1cTJsdGJNOTFvcmREdFgw?=
 =?utf-8?B?TEdGOXdXMDhEUVJ4UzdIS2VHMGNjT2JWZkhvN0dJNXNReW5mb2hNbFBmVFQ2?=
 =?utf-8?B?QkJLMDdrblluZXZIdHhLeXA1OWVUbWtBbnVRMW5vVkF6YmgyT0IzVE1jZ2VV?=
 =?utf-8?B?MEd6azVmNVNqbW0rTThLZU1NRXJsS29QQ1cwa0JyRGtzemYwYzBqWldXNk9P?=
 =?utf-8?B?VlhUK2tQcDB4VGI0YVNKcmdJZzluRk5McFZ4OG9OVExvTnI1UStNWkRjSmxT?=
 =?utf-8?B?TkJBOHExQXllVjhGeXYyUzM2SG8vYzdXYUxBaHlzV2RndTVhYjBaUE13M0lh?=
 =?utf-8?B?bXRHR2xLejFIYmd6STlGYjQ0WjgrNlZPZ1NIOTVsMThzUU9yZyswNyt1T2c2?=
 =?utf-8?B?MHUvQ2NTb1RJend2K1hvaTZHdXRuTlA4M1FUelFWSHNhRmYwcWVQOTRCVE5F?=
 =?utf-8?B?NG1lZkM2RjlJL3E2SUhrd25HSm1OcHhNVnA5azhwYjIzRC9QNkZhbDFBOFNw?=
 =?utf-8?B?YUpvSW81bGQvRnR5b0dBMTljVUtFanpsSENsRGY4NDQ0My9Xc3VWVEtjNkxT?=
 =?utf-8?B?TzJzUWJTRW9VS01UYmZjbjdnTVhrek12QmNWWGh6TFZZK1RRYTJ1di9Mb1ph?=
 =?utf-8?B?bFRTdWVCU2YvU3BQVWVSY3NEbHh6a3dyVFNNZG5wRCthZjFOSnlsZUFocDh2?=
 =?utf-8?B?bTFVcGpFclU3cE1XaFcvRFdnTGY3M3FBdDdvaUdKVlA3ZThiaGZDeGxwTGFw?=
 =?utf-8?B?N05VdjRqakxxWWtrUXVUZXFtMDcwSTZSNUVPQXYvSktSUWJTWGlZVTRxeDNr?=
 =?utf-8?B?dmNkU0xVZThXZmpSTjgvT2ZwK1NLdDJnOHdHR25pRE1vL2pRZU5WQ1NWaEk4?=
 =?utf-8?B?bGU0ZTNpRGpidE1NaGhRaDdVYVBnV0VvQm5PM25vcUdwRWRzOEp1Nlk0ZElN?=
 =?utf-8?B?eVNuNUlyVllTYmRIUENsV2VjTWZFZHNyTk1CTm1aNy80UXVPYitmS0s3WlNG?=
 =?utf-8?B?ZE1NdkJmWlZpTWFCUjNSaU1Oam13Nnp1VTFtUjFHUjZUZFlwMENncm0wRmRk?=
 =?utf-8?B?R2o2ZEJqc3BoS1pmZGNkT3JQQWQxRWlUT1NWTnpHYytZZ3BLdWh1Mzg5QzFN?=
 =?utf-8?B?bWFhQmRKUGZ1T2hGSDkxWjF4Z3M5Uzg0NG9QWTFpSzlla0UrMG5Vby94WnR3?=
 =?utf-8?B?eUFodVY1YW9GWHFaakN1emordWl4T1dUQXI2cEYwT1hNcWoycGx5L0QzVHND?=
 =?utf-8?B?d1liSUN6Z1FYYTUwejk4T3ZBQVM5RmgxenVudG5FOFVmdXhSOEZNWEdBWVla?=
 =?utf-8?B?VFdqNitrUitjV3U1dGlZVGNQOVIxNllrQ2JDcm5WL0Mwd2JBQW0yd2wyT05i?=
 =?utf-8?B?TUdoNmRrZmdQMmpvZ1VFTmxobC83SW92SFQ5TlJGVSs2MlV3Z3FrSVVzTTc4?=
 =?utf-8?B?SlpqU3BnaEoreVpjeXpMZ3V5UHV3cGVhaXRoTHhQSDNkRXdzSDJON2V3czlk?=
 =?utf-8?B?M0lpaWxwYUQ3SHpuSW5RNUZPSEFRcHkvNERJWm1aNmdhaGVxYnR0aHhyYTI2?=
 =?utf-8?B?NitZb1dwSUprOFBZbDg5dVFsT3FicVZGMlZOMkk5Mmxmd0JoVEFHbkpnbmNH?=
 =?utf-8?B?OVZ6c0tidEhHNGNocEZhd3ovdk5SZi96Wi80TmpGeWlIV1FiRnZ5WFIyQnVk?=
 =?utf-8?B?c0JrY2JYaE1zc2VTWEJIdGVYU3c4R3YrMjRacFpac09lTklIRUpDV2phTmdZ?=
 =?utf-8?Q?Ft7WrCQ6KcaXh/S4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2EB238CC3BAD2F4B97F571F5B86E9B40@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: TcVYsLNmTqrxYujaVu76O6uS7krEFluONKpdoOfIoxeZwnlZIeyAD7w9EiZWVhUPKbnnaUYsJZXYQGWqTT5V4CgcFzetBJawLBOAbF6cl/g/uG8tQTqX9TPLdS1qFvuLeOlrRoh9fXYxNZbB2knc/lZD+P99pnMtU+bZewWy/8DUuBATpwZ6VMhVOWO6Dkkk+LKBF95yolTVQUboDHlD/NF+FnnIgPbTyOM0bdC20NNcxSo2O4gOtGdngef+gPHee9AaR/zh5mHJf06errgKvBwpM8PUSoTZLgaAf3RW3Wr3IioFBZjIdf7dRiU0JBs8SqpQjSLi+3gR43YKXv4vng==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20744d22-ad82-4210-2d9c-08df5f5b8288
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:11:14.6285
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nGhHnALWj5jidwut3yIt0VDvlS2j7903auPj39cnf9cHSijDuK7Mgt9eW8bEAY/RJZyjkGS0HFZYhKQzEtNwfYFDDUX7S56hueYcF6bPBhI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU5PR03MB567411
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_041122_755343_E5B6BA6D 
X-CRM114-Status: GOOD (  18.27  )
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24g5LqULCAyMDI2LTEyLTE4IGF0IDEwOjE5ICswMTAwLCBLb25yYWQgRHliY2lvIHdyb3RlOg0K
PiANCj4gRXh0ZXJuYWwgZW1haWwgOiBQbGVhc2UgZG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4g
YXR0YWNobWVudHMgdW50aWwNCj4geW91IGhhdmUgdmVyaWZpZWQgdGhlIHNlbmRlciBvciB0aGUg
Y29udGVudC4NCj4gDQo+IA0KPiBPbiAxMi8xOC8yNiA3OjEzIEFNLCBDaHVuZmVuZyBZdW4gd3Jv
dGU6DQo+ID4gQ3VycmVudGx5LCB0Yl9pc19zd2l0Y2goKSBhbmQgdGJfdG9fc3dpdGNoKCkgYXJl
IGlubGluZSBmdW5jdGlvbnMNCj4gPiBpbg0KPiA+IHRiLmggdGhhdCBkaXJlY3RseSBpbnNwZWN0
IGRldi0+dHlwZSA9PSAmdGJfc3dpdGNoX3R5cGUuIEluDQo+ID4gYWRkaXRpb24sDQo+ID4gcGNp
LmMgaGFzIGFuIG9wZW4tY29kZWQgY2hpbGQgcm91dGVyIGxvb2t1cCBpbg0KPiA+IGljbF9uaGlf
aXNfZGV2aWNlX2Nvbm5lY3RlZCgpIHRoYXQgY2FsbHMgdGJfaXNfc3dpdGNoKCkuDQo+ID4gDQo+
ID4gVGhpcyBkaXJlY3RseSBleHBvc2VzIHRoZSBpbnRlcm5hbCBzdHJ1Y3QgZGV2aWNlX3R5cGUN
Cj4gPiB0Yl9zd2l0Y2hfdHlwZSB0bw0KPiA+IG91dHNpZGUgZmlsZXMuIEluIHByZXBhcmF0aW9u
IGZvciBtb2R1bGFyaXppbmcgUENJZSBOSEkgYW5kIElDTQ0KPiA+IHN1cHBvcnQNCj4gPiBpbnRv
IGEgc2VwYXJhdGUgbW9kdWxlLCBtYWtlIHRiX3N3aXRjaF90eXBlIHN0YXRpYywgYW5kIHJlbW92
ZSBpdA0KPiA+IGZyb20NCj4gPiB0Yi5oLg0KPiA+IA0KPiA+IEluIGFkZGl0aW9uLCBtb3ZlIHRo
ZSBjaGlsZCBkZXZpY2UgY2hlY2sgZnJvbSBwY2kuYyB0byBzd2l0Y2guYyBhcw0KPiA+IHRiX3N3
aXRjaF9oYXNfY2hpbGRyZW4oKSwgYW5kIGFsc28gYWNjb3VudCBmb3IgY29ubmVjdGVkIFhEb21h
aW5zLg0KPiA+IFdpdGhvdXQgY2hlY2tpbmcgZm9yIFhEb21haW5zLCBpY2xfbmhpX3N1c3BlbmQo
KSB3b3VsZCBpbmNvcnJlY3RseQ0KPiA+IGFzc3VtZQ0KPiA+IG5vIGRldmljZSBpcyBjb25uZWN0
ZWQgYW5kIGZvcmNlLXBvd2VyIGRvd24gdGhlIGNvbnRyb2xsZXIgZHVyaW5nDQo+ID4gc3VzcGVu
ZCwNCj4gPiBicmVha2luZyBhY3RpdmUgcGVlci10by1wZWVyIFhEb21haW4gbmV0d29ya2luZyBj
b25uZWN0aW9ucy4NCj4gPiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBDaHVuZmVuZyBZdW4gPGNodW5m
ZW5nLnl1bkBtZWRpYXRlay5jb20+DQo+ID4gLS0tDQo+IA0KPiBNeSBMTE0gcG9pbnRzIG91dCB0
aGF0IGFjcGkuYyBzdGlsbCByZWZlcnMgdG8gdGJfc3dpdGNoX3R5cGU6DQo+IA0KPiBzdGF0aWMg
c3RydWN0IGFjcGlfZGV2X3R5cGUgdGJfc3dpdGNoX2FjcGlfZGV2X3R5cGUgPSB7DQo+IMKgwqDC
oMKgwqDCoMKgIC5kZXZfdHlwZSA9ICZ0Yl9zd2l0Y2hfdHlwZSwNCj4gwqDCoMKgwqDCoMKgwqAg
LmZpbmRfY29tcGFuaW9uID0gdGJfYWNwaV9zd2l0Y2hfZmluZF9jb21wYW5pb24sDQo+IH07DQo+
IA0KPiAtIHRoaXMgY2FtZSBhcm91bmQgaW4gTm92ZW1iZXIsIGFyZSB5b3Ugb24gYSByZWNlbnQg
YmFzZT8NCkkgd2lsbCBkb3VibGUgY2hlY2sgaXQsIEkgc3RpbGwgYmFzZWQgb24gNy40LXJjMQ0K
DQpUaGFua3MNCj4gDQo+IEtvbnJhZA0KDQo=

