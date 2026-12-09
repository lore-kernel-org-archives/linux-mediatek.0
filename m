Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038E3606A32F
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 09:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wRieDYuF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEjCPFDv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHnjXW9w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=; b=wRieDYuFppo0f/
	kBr8p4h0Jtj/RQcrKElC5O7AgJFBJGddiITzEdmD+sErbOgaMG28BkjVq+4xT5gdW7tKdafKRSG4R
	eTicLxM/txQSk7yrncRtSN0EkT47t+my0PE4a1w/mykr7fkR+HOjQX30bdRHptUZBNROhiODDmgdv
	yaf1TO2U7fWbturgXqwVhyUqohlbBqWicbkmJCYp5eSGyuKAmcEQLSRI0wEjnsEc6Jp9o3anb+cQX
	WpHUQcAvscqqa8wgp7fwP2FWm1upnlMEb4a69RmTGwBVsWk8Pxm7UoetUurzxBe2zhWn5RAIgkrZk
	lIwFFdZIG5eel55ldCCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDox-0000000BLky-2G2V;
	Wed, 09 Dec 2026 09:18:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDoh-0000000BLhf-143h
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 09:18:42 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aJhn3273609
	for <linux-mediatek@lists.infradead.org>; Wed, 9 Dec 2026 09:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=; b=WEjCPFDvSTyEvmY2
	YHnriRtYkIyRKaK/1Cf+ByZSKHbCEYm8SRo1ZyLucCwAk1JqmWawf4kuIPhMODew
	EbJ2pYYxCWljj2kkI7M6GvawvRdECaCtkd5p9K0OtqNe+SEeQ/ZeZ5x8Mp0FQptl
	OtM6QzfCUTUvcc+atOMKpHAMPWxCqHX8DIkHnxwfuT3ISsL0sD2f0Z/Eo2Ju1L4b
	ugB8sv6nBKa89H6p1OsBKZm1AQg5ZTAwN9E5e2dqvf6yNMRZggoJucK7oMxzA2mq
	hWTlZaTbFDWFWrRJ2a+mYcDcoLS0BPy2HeEmUALW9Z0EEgOqFl+oS+zdh+FzFIaS
	PMYqTw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9rfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 09:18:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso1814031cf.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 01:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807891; x=1797412691; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=;
        b=NHnjXW9wfXju0CUgWtPlemwVq/Bbi5m10iTFbNOEuOGTJ7AcdU7fflx92i0ABsPeYD
         ORW4FMVz5VC9yiggZ4TnDSn258GBCKprK1+MAv8qLkiVc2WcsYGMNFTctBg9GfXTPFRQ
         /yr8+x5UXS4xlwzpFWrMmr43Fo2Krutis/qC6GN1pK/d31yDTSCW1yKXlVZKSNDsYKim
         HhH0RNciIKb4YwvyrWR4jgg9JrAMT2XNNBhizuCXkMqmsJRrn+etM5zxAnsygINibzYA
         VLf+JN9BhAWW6JDw8pm5zeWmitAVYAtqwnPkroykKC3QgV2XZdW8HY1zo1dthgQBz6Zq
         h5WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807891; x=1797412691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=;
        b=2yleSqobUoaTpInfRWbihZaxm5k37wXN3RyL41m1tHrFrbv3yRuQHR8+NprOu/o87N
         MI6uGQ8i74EOEiioB8Tq3CeGlnqOALLRI4b67lBuUOkU3FxqZBChn7Envb23FlnZfN6I
         DzhJzGdKQoGkAz5tKuNZpCD0Gglm2osXyFnfwPT1ZpqsgJXpw6YkDoufRsBWZT/X98XG
         oMTrrvunDWmOZWXXz8kd6P+vaBWsE2mRVbCic6xiy91/d3iv5mJTqxlQyUP9iwH/BrEj
         7x545noUTl+RbTisnIKu344Ibtkeq05y3Vj75rWN61ClaK6qjBinlgvT3Ajzb+mO4+8x
         1OAg==
X-Forwarded-Encrypted: i=1; AL+hErFgbxHepI6kpYmxCysSqcmdZW6hA2kZMvFb8xRdDmNRFPy8DVbVUvH4ZzHs9gVMMFgq/fx13SWSy1neE8Zicg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+CVu8t+U1fjI97vj1sRwlCFl1/RrIN9pMnCGloiKzpzLcDmpLk
	Ewl0GiKGFWWa7dKp7iT+vmaMnGbOgzkKru8B/1J9drrLV+Dm4n1+wwzEMp7fLVUnAQgV/6ghcD9
	velgS2jxDWH0nvPhwdrNaI4BF1dbd2ACQX7k7U3kYB2yDNUzHe/gjaDmnOLzJ1Vd7Xw+lnoZafw
	I=
X-Gm-Gg: AZFdTZcLSXQgmG74tOGN4RXCeNT50AWUG8Mk+O9W6cauh9tAwBoBe3lJQDIRJY9uzNc
	VGXTkfkXlMaakW0l4dY5tzIiJMvowcXqk1yIF5EgXfIK4nOIyhzNTZtmOHu61rHhngDnUwGUIRj
	wJZnjd5otXWXNhXNVrjVBRqJShCpNs+Jupgve4KKK4qy4+tgjbDoOVABu9jke7LB2gcYNvjJzb0
	1SEKK3rbk8rYkbYFdTTP6bPG+84NeOIeUVfY7703ICPkys0OTy7ScCccM3FNIZZPzHYkKe0UUPc
	5ramBFO9vwCCAZ1AaqVtlJnNNnok0CFxlO1emc9BN1eAoHjJFfrDzojIHltGV0PKkdmrK52j7oS
	lBPm9fqm6+O70pPXAAjGSrCzwlWaJb5JMO0htKkPtxSk46V+eqevN1G2RwLqUMmLgIDeHzg==
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28042291cf.2.1796807891343;
        Wed, 09 Dec 2026 01:18:11 -0800 (PST)
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28041891cf.2.1796807890767;
        Wed, 09 Dec 2026 01:18:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c6eab0sm60720666b.64.2026.12.09.01.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:18:09 -0800 (PST)
Message-ID: <95f22300-6c71-4d46-9011-637c1e1d00e3@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:18:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 01/14] thunderbolt: Fix error handling and unwind paths
 in nhi_probe()
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-2-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-2-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b191cd4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=w9-ePiQOUXkxLEX2OdsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: bKO056Ao6j-K9gTJ1HRNIlvcJfRqviJ-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX6wsLu0ICdLFA
 bRXXWaDwiI3buizi/JMqGepqlX6pGmLBkysmbkn66yDYq1wzcF/AUz3F3agbldA9UUv+TCgP6aw
 lWEf75YI63YDJ4V5QR4IGojuJBbP9SBxN4+u7AN3It/9AtDlVyWqDKyUGMg8QdrUU69fdxZ7qqu
 SfjdGM2m2VPSq3U/jAlFqgjsNXrRvn602D7oar5YwxfU84cI8Kdv+Nz64B+3h4EgA5Jg4Yih/c1
 DS19Oem7CPYPgju+GXvEnXEUrGUbYPzZA38zbDbX1k3VWGvogVsUtX1MeucF+Ck7VK2OqZYZzTB
 8FxMlHi+bk9ksmpa6y+ycIs39s/SoYGayzUMW0Sjmu45PmoIlbMjxCxofiFtQJcaTCJdBufrb/k
 A3yh1tvjK9qhAmLPyGC5VNnvZsS30q4RpIJFghq6HfSUy5RqHSIhWKrX/A/AkW0zEZPlILugMPD
 /JKh27KDrUWmsf5XUSw==
X-Proofpoint-GUID: bKO056Ao6j-K9gTJ1HRNIlvcJfRqviJ-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX9dC4ZgKgFBs/
 2iyI45aqWqZ7kscXis7bnIC+iQDo2Y0JIFT87k8iI7goeR4y11eU1FP5xei3p/uJoDSRkJzhxCd
 s+/4byBFllT2Fb1M9SSHkaBqIL/2hS8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_011835_741465_977A88F0 
X-CRM114-Status: GOOD (  15.80  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, nhi_probe() has several issues in its error unwind
> paths:
> 
> 1. Incomplete cleanup on failure:
> If an error occurs after interrupts are initialized, such as in
> nhi->ops->init() or nhi_select_cm(), nhi_probe() immediately
> returns without calling nhi_shutdown().
> This leaves resources uncleaned:
> - Hardware interrupt registers remain unmasked.
> - Any scheduled nhi->interrupt_work is not flushed before the driver
>   core frees the tb_nhi structure, risking a use-after-free.
> - For Ice Lake PCIe controllers, icl_nhi_ops.init powers on the
>   controller, but icl_nhi_shutdown() is never called to turn
>   force-power back off, leaking power.
> 
> 2. Fragile initialization order:
> dma_set_mask_and_coherent() and spin_lock_init(&nhi->lock) are called
> after nhi->ops->init_interrupts(). If a hardware interrupt fires
> immediately upon registration, nhi_msi() schedules interrupt_work,
> which acquires &nhi->lock before it is initialized. Furthermore, if
> DMA mask configuration fails, interrupts have already been allocated
> and must be torn down.
> 
> Improve the probe sequence and error handling:
> - Move dma_set_mask_and_coherent() and spin_lock_init() before
>   nhi->ops->init_interrupts(). If DMA mask setup fails, exit early
>   before interrupts are enabled.
> - Handle post-interrupt error paths by nhi_shutdown().
> 
> Fixes: e241d98e04ef ("thunderbolt: Separate out common NHI bits")

Sashiko points out some issues are older than that

in any case:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

