Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB44606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 02:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LavjGcFd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phr30bue
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=; b=LavjGcFd+outfM
	doaFEGxmiwYgylsKRDmk39g+fWFy8TmmYbvwkgkY85LcSBhyegQYUWaR/zhSlA3L4YdwM/d+qgmAB
	zXzpG7nuRG8t9MRiR3x7nG1Tjo9KJ111UA+XWB4Axv23vIMa6YQYZMY08HhiUC4YHLHOkKBdNpzaC
	2OqxJuGHGKarkrZuDKLUQw4BTeOVi3i8hI4kCF5t79uKF6nuy7iiPxQH1DnG4FN/MRM5zBmt5Isl7
	aY8etYDWHENV0vXfrZryQhRkM3Bxx4K0ljssnd17tHTOZbmNQEhrRkCUBXnzatg1VDtiQFIntKZVl
	0dg2AKI3mGP/F/AHABLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMhY-00000003IM1-1iCW;
	Tue, 29 Dec 2026 02:12:36 +0000
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMhV-00000003ILD-3cbb
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 02:12:35 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-9264e17585dso52178776d6.2
        for <linux-mediatek@lists.infradead.org>; Mon, 28 Dec 2026 18:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510352; x=1799115152; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
        b=phr30buesU9agKtV6YZXHsraUW/mnUUL5HfZoHBTeSM23MnDz/V0R7n/6f0OVB/2OR
         SbzyHfcDQ34Bko7XV7U1KLpR/MPOGZb4vTcFLIHO8BfvRv9lxkGM2vvViTlSR030uIVd
         1lAsp/ITHTLoXN72s1vvuFKgjbn7m/Nm4uEnuzqplRkVQWIYhgAl29d2wEn/6xTWGmha
         DPp0jvl1DLijJ8dAvHoDahbZLejA/7oWW9dUCqa0ae4aElq1xO2ssrOufH4thrlgMiWY
         Jj3pF/dCav89RK+3RwffmJc1joDuY4wVIdwoah25d/qiLWzB1bSE14ZPgMHhb2SlMIL9
         66Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510352; x=1799115152;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
        b=Wa1fOTun/4DsmuJJlNEw/CUm59BtyuV2uvy4ciYz9pRIZ3RBFRnSPInYolSr4BMEwx
         8hWdwW5+WK4O/0KQgbzQ56SzktkbimC3a/DdRnJNW3vs53DEe/ydt7W03HBUtmLyuCnQ
         acxh/zRH2jJnilfQWPbj72O+zmJ5suSuzXYW9sM6n+FTrHJViFJ8DgubH/lPpgD2Ka5O
         DpKonGkuRauOXIPQ5TIi+6ivgC5X2E18z9ub2Kicwb4AAke0RveHhN3UxBis4bS+A9bK
         4W2FPumwLAkcf/zfzTpD7ipDd4RXE2YfQQWu92IPJq7fSXgkifkCQLY9YLE/ckNTdzyd
         EKOw==
X-Forwarded-Encrypted: i=1; AL+hErG7UmN6rToFxIPm3hMxYD4G8dd1BhbzS6bpYCNLfAHbnXCJl8He+PeNVyHJmOiw98KdRsnH3IzViLTCwo0Fsg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGb8JNlbo7J29+X72bymEgf9Aj8xJupopBqf8xtZlxOgKGPCE/K
	vXkwID236G1tXM7HLrKP7fHNg2smvqM/Jny59nOI0do4SELNA9a0LhHN
X-Gm-Gg: AZFdTZe/2CCpUDSSv8yX5dkKOzgBkyDVnjvPgUn0R3grejSW5xf13ZkdgRlU1SyMfRP
	bP2PJw5RTwnwDijhyphYhxyUuEUSX1U2YQLdsmvh+TPwfzsY/+8QXGmNXULab2pPV5NtBkMwCgY
	9JcwBd8qEFKKf+5DZZl4CQgYB74ZxN2v+niKIZwbFeupqgVTW1yPxhJkfdXy/Zb2zCIdewlZcsL
	yE2yVd9gE/YUbV9UMebRe/5F5MZMgNmvTziurJ+kiCsMei4Cyn1KlNv66cJGo3dIFNFKxkrxYmI
	UMiFzjePeOjZvjcgQ8emJ9R0LKEn0BOir8QSG3TnjiSNzI7/ovlaguHd03ichhp3NMZkECvkFGd
	ssNJ0bZ6DQa+bOpLarATNox82r3aSerOWBAJfWS0ZO9g+PHKL/9JgOrS/XgeQntUTYBkHhkXW0J
	ivhlxRj3+p4E4lY8mAZTQ+XDaUlrSQtT6QRvCWFCU2dWhVQ+n8DZa6yCz9Ym2O4knilIFj1Q4d1
	Nb8ej5GkWKpOgxh/T+EnqQTRB5SxoLVXmkRAP2m3+tO4Rwoug2qTsnfOHsowCLEeqCg3wsp6fei
	nXjFt5fJl1yLS4kcFTKWlJBuAJtQq4pogYBEvSWn0y5HnxbMcrFieRjWdx52/NEnMa9stDIKLFk
	HbOU9jBXJo+YdhFml8DcRDE4g2FcSmaoc+xpz8XDqYzMSPHwera/9NqIhVXGY3SejEkcEn+RIbg
	==
X-Received: by 2002:a05:6214:62d:b0:924:9f27:42ed with SMTP id 6a1803df08f44-9249fe40d01mr396165566d6.31.1798510352053;
        Mon, 28 Dec 2026 18:12:32 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm249407716d6.10.2026.12.28.18.12.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 18:12:31 -0800 (PST)
Message-ID: <15c89220-6e89-4877-bacd-621053ff8cf4@gmail.com>
Date: Mon, 28 Dec 2026 21:12:30 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/mediatek: Hold a reference to the cached groups
To: mattcabrices@gmail.com, Yong Wu <yong.wu@mediatek.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_181233_923301_BE51A8DE 
X-CRM114-Status: GOOD (  10.14  )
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 11:01 PM, Matt Cabrices via B4 Relay wrote:
> From: Matt Cabrices <mattcabrices@gmail.com>

[...]
> Take a reference for m4u_group[], and drop it when the IOMMU is removed.[...]

Can repro on a Moto Pad (2026) MT6835 using a port kernel
(7.4 + MT6835 patches + out of tree decoder + generic KASAN). 

Without the patch the decoder probe fails once and removes its port
devices which frees their groups. The next modprobe gives the observed
behavior, slab use after free in iommu_group_ref_get() from
mtk_iommu_device_group(). With the patch load/unload works, resume/sus-
pend, no KASAN report or warnings.

Tested-by: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> 	group = data->m4u_group[groupid];
> 	if (!group) {
> 		group = iommu_group_alloc();
> +		/* m4u_group keeps a reference of its own: the devices may go and come back */
>  		if (!IS_ERR(group))
> -			data->m4u_group[groupid] = group;
> +			data->m4u_group[groupid] = iommu_group_ref_get(group);
> 	} else {
> 		iommu_group_ref_get(group);
> 	}
[...]

nit: I think the iommu_group_ref_get() is self-explanatory here since
its symmetrical with the else { below to increment the counter for
the cached copy inside data->m4u_group, so the comment could be dropped.

Best,
Haipeng

