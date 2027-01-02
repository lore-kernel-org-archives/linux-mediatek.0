Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAED606A683
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 14:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2LLmQW5N;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d9pA13bw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=USZNqyXMBzPFZp8k4Q6RArLvpQVoD+PpseLTgiRHOhc=; b=2LLmQW5NGgG0EZS+h3bZoZf/lS
	cg3QJA92EniwIpjJRKzEWtn9Jm4TNyTgpdAJl/IRTLHE6zejmnMRVaQSm0paEgGMTGOkpkfh6Xn91
	ziqNOKwVMWATNQzqbLG7dzhXkfvH4PbpUNIoZKiJ+AIugxIpuRNBTbt1aL0+JhRVdvvfNtPPdgTyC
	cXsPBt37cpYQq4pTWadz0FygI+nDtW3/fxkVu/JYYFFr3aq/eFw6n/e4CQUEk8VwEzRAb5a3Ja8oe
	EkgLiKoT5Mn0mimgNmKikk+ONNd/kj5R06q+KZvzYlLqrAzeP+2cIfRDr7A4m+aYaoeoisKbudV3K
	jvCemzxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0HG-00000002eHs-3IOx;
	Sat, 02 Jan 2027 14:40:14 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0HE-00000002eH6-2MXR
	for linux-mediatek@lists.infradead.org;
	Sat, 02 Jan 2027 14:40:13 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AC39C1A04E9;
	Sat,  2 Jan 2027 14:40:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 76DF6608CC;
	Sat,  2 Jan 2027 14:40:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 36AE21155006C;
	Sat, 02 Jan 2027 15:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798900808; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=USZNqyXMBzPFZp8k4Q6RArLvpQVoD+PpseLTgiRHOhc=;
	b=d9pA13bwhJX6y+9pqp6puqkfZWVRphQqYt8czyQuj264EmxnwtrHEeS/sLzGAUMrNZZ2wE
	+W93sPi4fJ66nPp67klpPbZNgLa1UtXI+Fd32O66O0E6bmlYnfrYQifu5lKBgAwywGh8DR
	b1hNRR0K1wLo6jN1oZwCC251qHg3y2wFhzjZGArgF0KZLR/rs/oH5TU8RImsYxKRVEs616
	NWd6zsLOyD/VLINSrV0bKsdNXZnMMo1BjzCJcCh7Fkb0oEFX3wjuHFa6tW3j6pbE7SPUDq
	W1isTB9TPppv5HSA6PqdaL15Tu77DEqy3uOWrychLbXaiE4lkAbK20w/8N2Iaw==
Date: Sat, 2 Jan 2027 15:40:04 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Eddie Huang <eddie.huang@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Karp Arabachyan <karpacho8@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] rtc: mt6397: Add alarm_irq_enable()
Message-ID: <179890079812.3124083.4926849256480444412.b4-ty@b4>
References: <20261215-rtc-mt6397-alarm-off-v1-1-9e06fe9bb62a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-rtc-mt6397-alarm-off-v1-1-9e06fe9bb62a@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_064012_752059_DDB0D79A 
X-CRM114-Status: GOOD (  10.05  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 01:46:20 +0300, Karp Arabachyan wrote:
> The driver has no alarm_irq_enable() callback, so the RTC core cannot
> disable the alarm: writing 0 to wakealarm, the RTC_AIE_OFF ioctl and
> the removal of the last RTC timer all leave the alarm armed in the
> PMIC, and a cancelled alarm still fires.
> 
> Add the callback. It sets or clears the one-shot alarm interrupt
> enable bits and commits them with the write trigger, as
> mtk_rtc_set_alarm() does.
> 
> [...]

Applied, thanks!

[1/1] rtc: mt6397: Add alarm_irq_enable()
      https://git.kernel.org/abelloni/c/ac1cba58bfb8

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

