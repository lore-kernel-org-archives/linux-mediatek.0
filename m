Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07D8606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 00:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3UTXZ1Bu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n9NG52we
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=; b=3UTXZ1BussZE2/0xGll8U0zcwV
	u+qasE4/oQ4CLnPw3Yn4HWmbxunOqDBn0Lm5JwD6FWgPQM2UPOowZz2ytvCqD4/Sps47MkdpoLFOg
	oxbAoXRIZ4r1TFc1kq2MELFJpr+IdS+Gsx9Vvpe4OvpQG4S1FExTgNKmyK8pctjSsOpZO3RV2iH2o
	0AV79mZQNFXoCuLsBWkZ9rcsFgAj88Zn3ZPlCoiIhF84+68P6YHRXGXbo71D3/bryXee+MhnKSePx
	/uq2VVtwEt4sPyyBUBWcQgdDu1K5fbvuXzNs0G11sxwPAA5MkuGYllWyg7SeL0Vct0MK2ilaZXTI1
	deknu0eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeM1f-00000000s22-1GxW;
	Fri, 18 Dec 2026 00:40:47 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeM1Y-00000000s04-48s0
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 00:40:45 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so973241b3a.0
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 16:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554440; cv=none;
        d=google.com; s=arc-20260327;
        b=o7EvvajfzTABbJmqxPOwjcaBT6chFsNiD9kdI2y0jlbJrombQzGTlMeNoZ6enc/fOX
         BWwO2ZE5fKD4bSAzc2lzOAoUirkgHTEoaQbIwoEdhyg7bPhcRf4UJRVDjzYSW2RxLETm
         xF5opCxel8dMQK7NiNIW8eTNKheNDa86/lEZW0xknLviMRf89LymwF43Vi6lqrho4nPn
         plMh+tXewlmK6gSZEteteNkP6f3P0frZnKHr18lBFM733cdJQHTl4RMqmg8Mv+0yycnr
         MySvLKqRc8LGhN69JT4bfuNXApT/xgGrgV4waGL61P6IUGQ3sZTCxihbNEnGY7Nm4/wX
         VtoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        fh=Mwmt0kkWNBFaJxMtE3WNoJlHVVkEUlmPI3m8cJVkRvU=;
        b=Z6o7IttLuWA/Gr2bh7fle4DFYJfE47IyLu7DS1j82pylq1MJ0vQDavPvvrV5DaHKPK
         KvBwzP/Aqim9CYczwgz3dx6ZYCyiFMX+Mncwnc69xeFcaggZ9mFUh6cTctstdCYmfSI4
         UGNyMNELg9i1wGCrk4N20RnwI/yXww2sI213uuv5g5BZccC1B4PBMhBNLI3P4xEV7rff
         oROzTvnxvnFlNGDTl1tNO2jj0Rk44aeGOV3a6lB8REBMhmAizl68L/mBiwF5jkBsOPkD
         p+nipDWo+CKJyUJDJagrEUqleZhm0wykbn6J+Rb8Hd1yt9WA3q5InZ+h8agEWl1+ZUpz
         2ehA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797554440; x=1798159240; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        b=n9NG52wekEFbx3Q66qGya0V6j85tYTCce+03BCZZNHozQpi53DBzTALkweKHGeGinY
         2gNU74W8/2IatuZTj43T6hXDSOJBDcFuGdDwg4qFyCv7vqcd8kdZ2OQUKOpiw8fqbZc6
         PzVFbpBfsr0j4inFWQtCN1cOFAOvycMHXwCbticLNAhyZkKp3tcnFX1PshIs4tMtHHOp
         gvrzVBAcTQJhTZBev1/bNA4157HZGH2pXKI7Go8DGCbPGvztcmoi6eAlCOXbHC/xHlsw
         XF1YakIKTkHcAbplZxTdtinF85yNX6YumjfsartTAz/RYtili99ij28MGAoN9wDNgeyZ
         kvUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554440; x=1798159240;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        b=hDyrqW8tuJs75qBsSWTa3RcKbxASOrTohEo4Hk5dDBUaS3ilYGWd9eQLhGS61rNJGA
         hIP0a6gsAF3WYkaEW88b4PffetkPyCd36j06FWrPB/1RzLWOHkOYcyORFVmgIBl/zLmT
         kJ8wzf+JJLbYMUSu6Jkb3N7yfJ4cUWsaplFVFzz1X7yej4c2TMI7y9RISAO1WPkNCPOf
         c49tGgEMQR1lXJuVW7S6bTdAomZqRvvx1NpVaUXANNVfe4+ZK6Ae1aY3Tdh4itpgoN4h
         5nN0IKe2wyh8G3hA4PuyhCaN/5i0z/Pg64i3S+Ot/NcjkZgfAveSXPsS7Rs9AXdPMjeL
         5wtw==
X-Forwarded-Encrypted: i=1; AL+hErGbTjbJdHq9K2YEUPEfoBQmuv1THfRk9PmxipF50mzFLox6ZRwexwhNbDRUAi+BQuSPPZ7F0INnzYupmqEJ3A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEoupq9IWM82H2Zi61gaoYF5udyvS5ivYOiv9o/BUZmK3rKIvGy
	gL6vF+HtX2uxk50nqYlz8eTDbTzOKMvpZeknHaKh1/5coz9ekvJQ8b7mpYGE3HsnTUcHVAZqy4S
	Ci/af766dCV1JIkl33RUOxrnfSOJ8nPxigLgreUoQ1w==
X-Gm-Gg: AZFdTZdtWScgQM03tsdVcQE5Jxl32dOYr3C7f0Ee5R/eZiLMzEOBcPCFVpaw5BKsO+E
	xIpocCT3I5TBminAp+Y9s5bwMI2+NBJYvy9i5GO+U8JNSR+tWFXvpJQoestLqof32C5XMMp/hvc
	A7P3RtAStJaXchnYTGhnh27X0q/X0mzZkpOvTnbxPmDoaLCQA4eb1UAKkhatpw0v2Y/h/hXloXl
	zETe5CKQ0NYj0VigTJfmiV+HUAgc13qbAXoNzk5sBKm6zQymnHKYR9O89XLFNsdZ5uflwpo/miZ
	2atU6mDq4IGxj/db1HoDVole30ZNtnIsB+vdHZVEA8eTYeDilCpBjelHOb7bgKhfLIxG084tPzw
	6wt5VTrFWZIt+8ULQI18h7uMMhJ1w1CyWSsFKcl+gDhw8GSX2k1ZHXJGEQ6C00YPeQAmfftsbvC
	Y3lQ==
X-Received: by 2002:a17:90b:4fc4:b0:3b9:47df:639 with SMTP id
 98e67ed59e1d1-3b97013dd36mr2915084a91.11.1797554439803; Thu, 17 Dec 2026
 16:40:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
 <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com> <sashiko-outbox-276411@kernel.org>
In-Reply-To: <sashiko-outbox-276411@kernel.org>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 18 Dec 2026 01:40:26 +0100
X-Gm-Features: Aa3M54oz9Yo8uJRnOc-nkGtDWV181SUz7P3eKDFwgq-rFRgd5zV_kQA_GK_DvO0
Message-ID: <CAFGrd9p8GNWs=-_5mZszRfm4QX_FrwQ9GAbQEDAPDOihAnOg=Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: sashiko-bot@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_164043_621172_C23C967F 
X-CRM114-Status: GOOD (  14.43  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 17 2026 at 23:49, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can the posted writel_relaxed() to MTK_SMMU_WP_IRQ_DIS in
> mtk_smmu_wp_irq_unmask() drop an early SMMU interrupt?
>
> wp->base is Device-nGnRE on arm64, so writes are posted relative to
> smmu->base.  arm_smmu_setup_irqs() unmasks the wrapper IRQ and immediately
> enables SMMU interrupts via arm_smmu_write_reg_sync(); if an interrupt
> arrives before the posted unmask lands, IRQ_DIS drops it before latching.

Right. The unmask done by request_irq() is followed by the IRQ_CTRL
write to the SMMU, which can reach the SMMU first, and a source that
fires while it is masked is lost. v3 reads IRQ_DIS back after the
write in irq_mask() and irq_unmask(), as the driver already does for
IRQ_ACK.

> [Severity: Medium]
> Should this fallback path also mask BIT(src) in MTK_SMMU_WP_IRQ_DIS before
> acknowledging the unmapped source?

No change here. The probe masks every source, and the core unmasks only
the sources that are requested, so a source without a mapping stays
masked and is never latched. It can only fire if IRQ_DIS is back at its
reset value after a power-off of the wrapper, which is the next point.

> [Severity: High]
> Will wrapper state be lost across system suspend when the required
> MT8196_POWER_DOMAIN_MM_INFRA1 power domain powers off?

This is known and stated in the cover letter. On the board I test with,
the boot firmware holds a vote that keeps MM_INFRA1 on, and the wrapper
and SMMU registers are unchanged after s2idle. If the domain did go
off, the SMMU would lose its configuration too: arm-smmu-v3 has no
suspend support yet, so restoring the wrapper alone would not bring the
interrupts back. For the same reason, runtime PM in the wrapper would
not let the domain go off while the SMMU in it has none.

A resume_noirq callback that restores the wrapper registers belongs
with the arm-smmu-v3 sleep support [1].

[1] https://lore.kernel.org/all/20260929034510.2023173-1-praan@google.com/

Thanks,
Alexandre

