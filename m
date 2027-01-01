Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF12606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 23:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gRhfqH/G;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DqMiy1hQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a19QCigOX3NDQdKRwoS4/PD8dr5xcoNVP0TSbiFOtz4=; b=gRhfqH/GQx9czzS9hN+wd6yobd
	jkC1zAXrJ/nllVPEGzgNTvYhERI2Kb2ZMJdjT7UYnqkD8dFnqwnO2HBs7aYhZdiJt8z3TxtHLaG3S
	TuNnCGIuoYUI0Uin4ap5KZXzacPyGXtxYPqiD/k3x1pb42DA0ziGQUSF2WJ03D3S22RtUTEB3//OL
	X2emeX/IoV6/gCMp1KzrcLY9Ry02EE7YrDY2VgU1r5yrtH2+PhAUC40lw3OC21a2iYAPBv4KCELYU
	lVQRXPam21fGCOoHb7VzLqq5QUXV1qDuqevCtKLH60urrSeUWrcTkrhdUjd8prx8j7TIZhfeDmgVz
	Yszku9MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjm7S-00000001zZw-2fv0;
	Fri, 01 Jan 2027 23:33:10 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjm7P-00000001zYX-0Nj0;
	Fri, 01 Jan 2027 23:33:08 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 21652C6344B;
	Fri,  1 Jan 2027 23:33:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1324A608D0;
	Fri,  1 Jan 2027 23:33:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8D4C511550051;
	Sat, 02 Jan 2027 00:32:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798846384; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=a19QCigOX3NDQdKRwoS4/PD8dr5xcoNVP0TSbiFOtz4=;
	b=DqMiy1hQmpMu/A9GLe+E9rdtPtkOQGn0tdGDPzmtI9ar1qI5xOuNj/Djnc4IDbxSVyr6NV
	hCTI78YgfVipSjJO8t0iVHdD1GyyzyrY+qVcGruQlE6rnxTHmadTg14hEHpWC3ixDvt5CW
	06SBaynOLKe4xWuDTRd+79wYLjcldyqofk40Ki7tzrJpuQI/QjZg6t1Ljp6F3EIFuzLeO5
	VVcBo2FfK+l7LIV848wRBj0mmsJIlajenVAbI6mM2fB76KFD+B4+fKZnxTxJM+BaS3AEQl
	TdsAC9oEisJKqk0yNJ/NwgJGdlf6f1NZ2xQsGFitMea37vh3Lu952T5fuNdv3w==
Date: Sat, 2 Jan 2027 00:32:57 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Sen Chu <sen.chu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>, Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>
Cc: linux-pm@vger.kernel.org, mfd@lists.linux.dev,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org
Subject: Re: [PATCH v3 0/2] rtc: mt6397: provide the RTC's 32 kHz output as a
 clock
Message-ID: <179884633926.3057784.12992585962652156792.b4-ty@b4>
References: <20261116-rbrue-suez-upstreaming-mt6397-rtc-32k-v3-0-179145eb7e89@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116-rbrue-suez-upstreaming-mt6397-rtc-32k-v3-0-179145eb7e89@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_153307_269561_19020B73 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 12:46:32 -0600, Ryan Brue wrote:
> The MT6397 RTC drives a 32 kHz clock out of the PMIC, which boards use as
> the sleep clock of a Wi-Fi/Bluetooth combo chip. RTC_CON.F32KOB gates it,
> and mainline never touches that bit, so the chip only works if the
> bootloader happened to turn the output on.
> 
> On the Amazon Fire HD 10 (2017), which can boot through U-Boot instead of
> the vendor's LK, nothing sets it in the former - LK sets the bit at every
> boot, and the MT6630 combo chip's Wi-Fi and Bluetooth never come up.
> Letting the RTC provide the output as a clock lets the chip's
> mmc-pwrseq-simple enable it. With the clock wired up both came up on that
> board in two boots out of two, and in none of three without it.
> 
> [...]

Applied, thanks!

[1/2] rtc: mt6397: rename the write trigger register offset
      https://git.kernel.org/abelloni/c/d7da201cdfdd
[2/2] rtc: mt6397: provide the 32 kHz output as a clock
      https://git.kernel.org/abelloni/c/bdb6c876064c

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

