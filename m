Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBDC606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 15:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CE9VTLmH;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pOilsD5x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Subject:From:Cc:To:Date:Message-ID:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=f9xGUdhln6AAoT1sYvCClDoSpB9dIRt8DJukcYbfqYw=; b=CE9VTLmH67CVdMqYaMPL98rh35
	9M4lNO1yGn3eW8JMtyHeK7U46EP1rDp759H6Elrnywd6Msyr23NJp8AsZpXJsD28qrj82moRRFBXU
	wb14ZKHAWxRX0mot64P+PCJoK4xR1QSwvQntr1tgzro3L2yLEg4UB8v160ogqIHeT97xEqmPDXmeM
	E3gBoML5Yadcb98dUqX/BiYTBSECaHRwAG1Cp6ohlMNY+dPK9yamETVwY8MfWV7aAxFfUTphb6Qvu
	/ax24fgCo1SfhIE6o2ZfJtarJSFH7nDKDiwAku/NkvEKvimZh+h+cMLiAF0GnsBsSVJESqVdEnl2w
	3z1b3rbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTp9-0000000HYL2-1q3X;
	Sat, 26 Dec 2026 15:36:47 +0000
Received: from mail-northeuropeazolkn190110001.outbound.protection.outlook.com ([2a01:111:f403:d200::1] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTp5-0000000HYKi-2ftR
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 15:36:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rbta8YqQRuAPHg5PF3tr0+hkX4gspo6LdL8h97XviSMjNHNMfScq3NsdZv9cOp4djycQOo58S8k0Xy6Th3dSTedF04bEupOQHVYNAMENSU3rtM3RjFbUs0MACAO1sbDQzugMxCxtZC1ADWP3cfBzFmR3G04soPsOb8Fg8s/UNihcvoopL/L7JQEJf3w9L7oLlJJZRLYynQCUH4HlxvOUseJTbfXIKZp00na+BfZPEXqK//z/X/pV5X2+M7rwTF3TMNNH5UYLW4Zo9hWkeK+Z6SHaFA2xXCJpByG3E1DUngf/NoK3xH5XIRuhJAAlGpS3C1v0nkhznQHHb88JkWxGBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f9xGUdhln6AAoT1sYvCClDoSpB9dIRt8DJukcYbfqYw=;
 b=N9UhuvBjhpmgMIhd9MGZ/U1hDRXyGjK1svaKuH/tbbArkXC3o7tYRwwJVq0zEvVEquRGbsxgGinJuJSaaPv14TvcTq4ajZ2v81XmoRvtPQtGE0EF6py7ciyHXVwus4Iy2qJ0RPvaAwXGnHelraG4r86QHh79PrmQRD1Qt6/ldvffYHxz6NT46jTuD0LRstp4ovjyV2NBZ7mNgYZBkDHxixH1fV+e2xgM6BUTmYTajzgc9cu6L4s2NeUl3X2Dh9sRGX3t4vWc/lHtgVpmfNRQG7qO9d+H76f/pKo7M39ZjtV8i/fxxPfF5jHRmspIZLwvo7GBChuCOWi4iXVgLT/RuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f9xGUdhln6AAoT1sYvCClDoSpB9dIRt8DJukcYbfqYw=;
 b=pOilsD5xVwPQPjeO5uCOXOoWM5LqjXb4MUp40B6PFfLxrDsQ4sj1LQEfY23O4z3LVzbQ7oIP3D4oNQoQCqg9hR7uhEJzz9nRGqKIfS//1hSgDtuhG2+qGG+JduvHlHnNJqoBTpBNGyhOuTrUSsUOPF/1kfSUz9V5Q8JIIIhqash5F+wNx0jw+T3758QOMYapnoAfm4ZE7YUyD2HwwNCh7Pmk3bGVnPypCTIieATzEcp9VCNPP/pbbF+YvQXVgojresIKNmh5aweU7sUQIz/idzsvbwMTpGp/T2gl67dnMr+0OWwK0A0zNeZLiHEtSZGcVsLyujRWCYkSBF9K+Z2aSA==
Received: from DU5PR02MB10474.eurprd02.prod.outlook.com (2603:10a6:10:51b::12)
 by DB9PR02MB6681.eurprd02.prod.outlook.com with HTTP via P2P; Sat, 26 Dec
 2026 15:36:37 +0000
Received: from DU5PR02MB10474.eurprd02.prod.outlook.com
 ([fe80::e45b:8246:bc08:6e33]) by DU5PR02MB10474.eurprd02.prod.outlook.com
 ([fe80::e45b:8246:bc08:6e33%3]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 15:36:37 +0000
Message-ID: <DU5PR02MB10474BABE37E0F77974BEAB42D924A@DU5PR02MB10474.eurprd02.prod.outlook.com>
Date: Sat, 26 Dec 2026 16:36:35 +0100
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-bluetooth@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, linux-firmware@kernel.org,
 sean.wang@mediatek.com, chris.lu@mediatek.com, luiz.dentz@gmail.com
From: Felipe Bustillo <felipebustillo@outlook.com>
Subject: [REGRESSION] MT7925 Bluetooth: WMT command timeout (-110) at boot
 with firmware 20261126113256
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0008.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::8) To DU5PR02MB10474.eurprd02.prod.outlook.com
 (2603:10a6:10:51b::12)
X-Microsoft-Original-Message-ID: <0d7ba5e3-08dd-4e7a-9d07-388d8341338c@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: DU5PR02MB10474:EE_|DB9PR02MB6681:EE_
X-MS-PublicTrafficType: Email
client-request-id: 96375507-b8ea-450f-8d2c-89fc46694c32
request-id: 6f56c12e-090e-4eb8-576f-08df6366076c
X-MS-Office365-Filtering-Correlation-Id: 6f56c12e-090e-4eb8-576f-08df6366076c
X-Microsoft-Antispam: BCL:0;ARA:14566002|6090799003|19110799012|8060799015|39105399006|261223233016899003|5072599009|23021999003|15080799012|24021099003|20031999006|41001999006|25010399006|4140399003|440099028|3412199025|40105399003;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?WWVlb0s1NC9UWnFISENuZEtQRE9aRCtaRVlQUG1PVHJzcEpOQmw1K0cvRFRG?=
 =?utf-8?B?aGpJdzRkOG1mQU1mUVM1TTZOY3kvY1BFVENjdWw0OXZlMHpzVEN2aDFTdUU3?=
 =?utf-8?B?TzJ1OFpYUUNUdWdqSldBbDlOV05QRFRaaHBQV2JQSjlLUUFNVmtHcGRRZmdS?=
 =?utf-8?B?aGlmTFhLc3hrbUlpSVNkWG9hbGdWaStXVk1hY202QkJ4emgwSmh4UStZRVJF?=
 =?utf-8?B?WUNKZU1FVUs3U0gxb2pPVExrU3ZETG00SnBObzhMd1FyM1lUTlBGM1dNOU03?=
 =?utf-8?B?c1BYK1JiZDJBdGo1ZFRlNjFValg3emRkQXp2dXgrMHc3RnJld0h3NkFlWWNL?=
 =?utf-8?B?UGRWcGlZL2VCN0Z3NUNOUXByNlBRMXRtdC9PVXMwU2dyTWZtLzl3L2kwV01H?=
 =?utf-8?B?U21YK3RiMFZTMHlxeTNQWVJJR21SQjUraDdkdFhkTXZreXgyeTd4a3FibEpO?=
 =?utf-8?B?OW16aUNXSHlxRVowWHg4K2pTOGJxOURKdTg1R2c1aHFUb2loRTF6eExMc1Ni?=
 =?utf-8?B?bEM2REtLSzJFQ3NDWmttcWdYWVJHRVp1U01ma1BqczBrWkpLbVloeThyTFRY?=
 =?utf-8?B?WnAvaVlQMnd4L1VxQVRQMjh6S2ozV1pUdTVlTHUzZTlnbzR5VVZPWmVCT2xE?=
 =?utf-8?B?Mmk0VmExWVJOcEdabDVwNU5jTW5ZZDBsV1ZpYVBPTXVYZEJldkdqeUREUUdE?=
 =?utf-8?B?bmdkUHBaTUpQMUl0eWh5WE0xbHlEUnFGaEYvZEtqNDhiUE5TTzljcWcvUzlS?=
 =?utf-8?B?WXRqTmUrLzBkYlFsUUN3Q0tvdUNUSUhKbitkdUlUSGE2NW82TWtoaW1zRm82?=
 =?utf-8?B?VWpvMnBMQUJpS0FZQVBnaVBuNExLOFRzbWozcVNONHU4ZG1HRUQrWjNyeVZI?=
 =?utf-8?B?T0tscnVxdmt5cUlQa1F6SWk0VklsK09ENG9ndTdxUjA4Q1V5ZElVNEhHdkxQ?=
 =?utf-8?B?L1F5U21PSFlhY0E5SUFDTmVtU0g0cDZhL0lPQmJmU2FXWGRNVFQ5Z2tWK21s?=
 =?utf-8?B?SlpDb01BL2pGVFhXbk9abUptTm15ZW1vOHdRTTA2V09hOVdlTGhUd1ZIL1lR?=
 =?utf-8?B?M0FmRmhsSktSSXJnZXZmb2pjUmF2UXZiNnlsVExVdS8zWWdpaTZYenBKQW5i?=
 =?utf-8?B?V2JHWU9pNE9hNkNpbDIyYUl5U0ErTDFnZmN5dVNsL1B6T1FXT25qVFp4Njkr?=
 =?utf-8?B?V3dxazk2ZDAwNnBUNXFWZ1hPVWVIRkpGcTAyUFhFQ200ZmJ0ZUU5RXN5Mnpz?=
 =?utf-8?B?bEFaOUNoSEVNenVFTmR2amRzSi9Wa2dzcEllY3c5eCswNGdnREVObHVEOUxN?=
 =?utf-8?B?ODM4ZHlqc0JFclZWVWIxZnZYdVE2TXVkUnp1UHdvaTRjRVlybnAvMEFOMjZl?=
 =?utf-8?Q?D9kS0x5mLlhusOsMR6eO7dcv29Mzbbmw=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?KzUrTWQ1VEE4SHhUaVZodUVGQTVPNGVNK1QwMW8yUGRvOHFQZXNHNTJpSnpi?=
 =?utf-8?B?RHViU2NiNy9NUGlYWW1KTUo0VFVTQ3kzYjYrRkJhaVJ0Rk1uUmE0Nk11Sk9Z?=
 =?utf-8?B?Z3NhTGxEeHo4bHV1dys3a1UwLzc0K0NHdjRUN3hReHVXS0V5OWVCOU1ZRFA5?=
 =?utf-8?B?YzhYY0VBQUtFcVRZOXlZeXpraWVNOEIvMDQ2a0JRKzFrdnpNbHBHaXRYMURk?=
 =?utf-8?B?aHNMYzNydzhtVDJhbkN4cXRPcXh5TDZlaFRJOEtPY3ZYY3NiOHpkYk0vZVBF?=
 =?utf-8?B?R1NEOThjWm9MK1ozbWtFcnFCcE01MWc2UklHQUtuQlFHS1Y1dTN1ZGlnaXdv?=
 =?utf-8?B?b1ZsS0xGRDNUNnVISk8xQW4zaS95a0h5SlBPU0licW9wTDc1TThLcW80ZnIx?=
 =?utf-8?B?OFF6SXo5aTltaGtYODBxRUdIdHdUQzNmdUNITzYxWlBOTjE4Znl0a1llZytz?=
 =?utf-8?B?L3ZzNkRSRTVVRy9QUGdVdy9uUnB0b3p2TStUUGwwYWkrUnN6V0dVbS80Ykc0?=
 =?utf-8?B?OHJsS1FERDlCczdEb2pIYzBOT3dZSGVlQ3p1Y0FWS09ja0h3S2ZsOGxBaytC?=
 =?utf-8?B?RmhzTmtjNU9hU2NKdmczalZlQTNuVFFQRHpzcU5uSklmaEJXUmhpYU4wOXgz?=
 =?utf-8?B?ekpUQXhOMitSYm9wN0V6TTVxbFI2S2lZcVhXWnRpMXN4VTdnVXl0UUd2YlFS?=
 =?utf-8?B?dWszcVRkaTRrSWx6bGl5VU9rTTA4bHpYTkR5UUh5cEIrZHJEVjhzdFpwU0d2?=
 =?utf-8?B?WElydEZKaTExMUIyL2o1ODQ2VHpuTVY3bk05emRwbkpseVFjWXhML1pUODBN?=
 =?utf-8?B?WjNwWlhSaGJtN0YvdittNGg1bDVNaU9mMHpuTGtqbm82K25HdkZyM2ZyN3U0?=
 =?utf-8?B?TC9VcTkzRVFIU2xUSUJDQUtxaDJuM3NPQ2FMU0pwTjB4OWk3L2lMdEdqQmsw?=
 =?utf-8?B?aGFRN2FwYUpnOFBRaFM0S0NmaVg1MUw0alQ1Yk54VWwwa2RmNm9xOW5WWllm?=
 =?utf-8?B?eHhqdm1JT3VTcHU4ZDBPMzZvUExvL3V4NHcwRitPM0t0a0Y4MktjUmlpTTk5?=
 =?utf-8?B?WC9Pcmp3R1dQWjJXNnBUV1VVMDFJTUEzNWlGSW9JaXg0eGxMY0tTRHlySDNU?=
 =?utf-8?B?VkU0clAyY3R3eVZvRUhuTnhxQ3ArRE94TVdhdEZycnkxZjNpaXpyYXQvVTlF?=
 =?utf-8?B?dG5ROEZ1STVXYkFkOWkzMDlJcXFEcWJRaGN2Z0FBa3dTVGlvanE3RGErQWFu?=
 =?utf-8?B?Y0JETElsZWQ0YW8xMDREOUpqVjVxM0k2aUdpQWt6ajdoSENmTGRNOUZEZ0h1?=
 =?utf-8?B?R29tdy9XeXY4UUcvMHIrSWc1L0J1YzJodUhVVWZBVzBweUVtZnFHZVlsVEty?=
 =?utf-8?B?cXVXdUhBQkV4aThXVjJ2cC9sMldVMlVCSlhoMEd1bS9Yd3l2ZVhxYWw4UkZY?=
 =?utf-8?B?cmswKzE2alpEMHZqdFNvcStxWWluS05JYXlFU1RZL3JEZlNYRlJSUUJvZjFZ?=
 =?utf-8?B?NjdONVM2L0d3YnlyYzl1RG1NR2w2YjNZV1VOWW5hTVZlRXJ6MXZESmhsZFQx?=
 =?utf-8?B?STdRb1RxRGZTTlZjbE40SUpWQ2paOStwYklpVHBzTmVNVFFsYkpCMWEzbHFv?=
 =?utf-8?B?dXIyaGx5eFdqYWY0Y1ZKdUU4UW5RTTBDcFJnNHlucytmOGRWMzd4dUhkVG1q?=
 =?utf-8?B?enVuWGQzd3NzTTRxVGhzL3ZueExJRTNuZ2IyMG9LVEZBSURONXJyRHYvQVE4?=
 =?utf-8?B?YUpiZmJsdmlYbHI3clVxck95VmhQK2dzaHBVa29lbCtSM2dpeDJuaUtDaFdH?=
 =?utf-8?B?L2U3d1ZKY2EwVmRZUGlMWCtKeEZiNThoZ2w3K0RVN0lOTjlYVjR5Q0F3ZldC?=
 =?utf-8?B?M2RXK3ZyQzJEUk1JVHI1WnNIcjYzZUQyNXg4UEZDSzM2alE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f56c12e-090e-4eb8-576f-08df6366076c
X-MS-Exchange-CrossTenant-AuthSource: DU5PR02MB10474.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 15:36:37.5504
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB6681
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_073643_890185_22FAB682 
X-CRM114-Status: UNSURE (   3.62  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

After updating linux-firmware from 20261124 to 20261224, Bluetooth on my 
MT7925 fails its first initialisation at boot with a WMT command 
timeout. Going back to the 20261124 MediaTek firmware package, with the 
same kernel, makes it initialise at the first attempt.

HARDWARE AND SOFTWARE

Board: ASUS ROG STRIX B860-I GAMING WIFI, BIOS 1801
WiFi: MT7925 PCIe [14c3:7925]
Bluetooth: USB 13d3:3602 (IMC Networks)
Kernel: 7.3.11-arch1-2 (tainted by the out-of-tree NVIDIA open module)
Distribution: Arch Linux

RESULTS (all on kernel 7.3.11)

Boot 1, BT firmware 20261126113256: failed, no usable controller.
Boot 2, BT firmware 20261126113256, after a full power-off: failed, then 
recovered after a USB reset.
Boot 3, BT firmware 20261016233221, after a full power-off: worked at 
the first attempt.

The ten boots before the update, on kernels 7.3.8 to 7.3.10 with BT 
firmware 20261016233221, all initialised without a WMT timeout.

BOOT 1

[    3.791005] Bluetooth: hci0: Loading BT firmware: 
mediatek/mt7925/BT_RAM_CODE_MT7925_1_1_hdr.bin
[    3.791012] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build 
Time: 20261126113256
[   14.449159] Bluetooth: hci0: Execution of wmt command timed out
[   14.449364] Bluetooth: hci0: Failed to send wmt func ctrl (-110)

BOOT 2

[    3.586005] Bluetooth: hci0: Loading BT firmware: 
mediatek/mt7925/BT_RAM_CODE_MT7925_1_1_hdr.bin
[    3.586015] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build 
Time: 20261126113256
[   13.937010] Bluetooth: hci0: Execution of wmt command timed out
[   13.937069] Bluetooth: hci0: Failed to send wmt patch dwnld (-110)
[   13.937076] Bluetooth: hci0: Failed to set up firmware (-110)
[   14.163036] usb 3-14: reset high-speed USB device number 4 using xhci_hcd
[   14.291013] Bluetooth: hci1: Loading BT firmware: 
mediatek/mt7925/BT_RAM_CODE_MT7925_1_1_hdr.bin
[   14.291051] Bluetooth: hci1: BT HW ver: 0x7925, SW ver: 0x0000, Build 
Time: 20261126113256
[   16.083162] Bluetooth: hci1: Device setup in 1750545 usecs

BOOT 3

[    3.674004] Bluetooth: hci0: Loading BT firmware: 
mediatek/mt7925/BT_RAM_CODE_MT7925_1_1_hdr.bin
[    3.674020] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build 
Time: 20261016233221
[    5.459051] Bluetooth: hci0: Device setup in 1743797 usecs

SUSPECTED CHANGE

linux-firmware commit 9a4b898c9fc2 ("mediatek MT7925: update bluetooth 
firmware to 20261126113256").

I have not isolated it to that file. The package downgrade also moved 
the MT7925 WiFi firmware from 20261126112940a / 20261126113102 back to 
20261016232915a / 20261016233029, so the WiFi firmware on the same chip 
could be involved. The sample is also small: two failing boots and one 
good boot on this kernel.

I can test firmware builds or driver patches, and provide full dmesg 
output on request.

Regards,
Felipe Bustillo


