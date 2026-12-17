Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA97606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 07:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YzwDXwnn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHD4OPgd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=; b=YzwDXwnn5P8gxH
	S0J9C1qTkRMaJGZRZbiyVeFhuDOq0nhdmCwSUACSgFBV/9nPyKEcx2c5qO0k2KHwhlVU+sfX13UyN
	GZIMr6Xjt/OlbI78SvtnLHjWEw6Id5R5Qi22si576Kl8G697cWETHfbtp558VOveojH6OGYTh0IQT
	sZIjdXfQuJ3kId2Kn1Vu84HM4vd0ALobi5nlmPhVlSXlnGlk8JThrjiLgWIgNAAgyi83TtV+9LfON
	R60yUTAohca4cuQwybLbvrnd9R8sohNW0eNh9TgSeyLRFN6dE1/WAzqqtW5IVc3qyOF5F5Vlp38Nt
	KTvmYxw9HYuj9hEKuxGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5iu-0000000FvWp-0uqU;
	Thu, 17 Dec 2026 07:16:20 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5ir-0000000FvVd-1EfA
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 07:16:18 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so4252805e9.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 23:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491775; x=1798096575; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=cHD4OPgdtLcV92g+zrnFhLEdeyn+647fs6AVKCvGUR2zxO3LEtwTtSOFgJffotlGmH
         EFC9e6OAEYemu4C2Qe9J/Jns6z8qbekYWX6wqkbfoNNZt561GVRwUcgrKivqxPU5wPtm
         ZfKu7Dlsf5Cg23jynphkX3ntdhezj5BmmZ4Vi+5klK5BR1nIipt2LxMQR3BG/oPbcPHl
         eX37193K4i7T+3tOVP2hGVs3R14jxkC0XfJbF+K+6dQtqHcpC2dDh8Aih669cmZS3X0R
         n0Jd1JXA0FIFZBLoQfivaORVE4UBCsFFiEvyA/vIgas/iHSR+eUcgmubV5g/RF4Cu5of
         mdAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491775; x=1798096575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=gz93tIpyL3CNQPIvkQQ89lfTfnYjI9GP+p2Wyk+w8ZN1pwZ6qOm7V5vQzvbh9L510X
         jDlClUrdB1Gk+9/70DIsAektr1aP7zVyIpBnHbJmWZ0dt5Qe0+JPSWmLz26rSt4ZaCv5
         AZYgIBG9z4Lex1D1tVuID6Uy4ks1yeCgqBLiikMW7d7zZYL0MkZYzUbvwmWtbCF7WB8H
         4kxZozC0Jii9wd6N/eHEEmIIh5AIrLPe7PtPvEfDws3RHJ9+8FefqyHZpQ6yMrNt3ZeG
         C3JZvG/HLe6lS9laK3q2uKsG2+PqsfWaRdyokMPxcOER7/VeY5gxnaOtsSBsdMmDGSdA
         p9Pw==
X-Forwarded-Encrypted: i=1; AL+hErE8sK/LKsh0N3q4cBl/0nW1J9elSaEz8+oQyDBuK5mJCpSGsq0yoXXOsDLe0066LdzCoMhxj+Z9mI7VA7kMbA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGPiZt/aQt7kQYg+Cy7z6zlI3CFMKoRTS2sadDzM4WtymXIuxUU
	+7H47fSAcPOpUhza93vnCYrbQ90PRwzPPNbMBmokj1qILSh7QqlRGe5E
X-Gm-Gg: AZFdTZemuY+oJ9dOphaZw0ThCGomUSmtXw0vYGBMLhLBk0h7O4CgKvvxPBObQXe4jf5
	xCbLFLRJyylyFIYvBr2rGljFjHsBMtQdppki/tVphEfYm45NfP7Ynt+UFrLLUnBc1XzsU0Ft7xI
	wZfGu+4wQvZPvWd/xyObK/40LIC54aGLeoub1XXGpzVEhZDB0NPzOIi094T6smbxkYlAgKJFboW
	w22aYSNVDRQswcmccrf8N+/xecy2Lh1Sge13cElF8GV/S7ex8UV6LbH+wD7ITsvQB7zg9XHDVQz
	58eXOOwNtKKUXSI5Oaen+8JzQY42uRJHwiOmqgFa2j8D+Bq1mIC8qFjf1jGdO/9EaVGFfNxzpO8
	aWrVUmnW2BzECpQ1hhQbhv3PLJU0s5dUD09Aw+ry8YOaW1+cUWuzHtI6vbXj8N6Mrdt0TTK9o9c
	RrDFd3PRpSCV2Ng++CXVvxuHMvTP7iwaMVFdAXJWaJ4F5wF4jrvdRqEZxGpzZTgl7cT5bZ9Ma3M
	d3ZVdjWOut1W+5mqrLM4uibBnbUvm1SOnKF42Zjc18mCT91xT9UDIK8o1zirNTFNjm4wTCP/0XN
	ypw4CZnoeQMuBaiRm9czA7OJ/NN86gKgFzGW9lz5dijxWcYAGJxm18keK6snXrg=
X-Received: by 2002:a05:600c:1d02:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bd9e0b40b9mr14416865e9.8.1797491774768;
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm195157305e9.14.2026.12.16.23.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org
Cc: lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	lee@kernel.org,
	u.kleine-koenig@baylibre.com,
	ansuelsmth@gmail.com,
	mikhail.kshevetskiy@iopsys.eu,
	benjamin.larsson@genexis.eu,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Thu, 17 Dec 2026 15:16:06 +0800
Message-ID: <20261217071606.366715-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216092244.125599-1-shanshanzhang711@gmail.com>
References: <20261216092244.125599-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_231617_346256_19065FBA 
X-CRM114-Status: UNSURE (   8.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus, hi all,

Sorry about my previous replies. I used an AI tool to help me
organize my English, and the replies ended up sounding rather
robotic. I also didn't give enough thought to the architectural
questions you raised.

I'm sorry for sending duplicate emails as well. That was a mistake
on my side.

I've decided to withdraw this patch. Please drop all versions
from your queues.

I originally found this issue with our static checker. I don't
have an EN7581 board, and without hardware to test on, I don't
think I can properly address the probe ordering and device
dependency issues or justify broader changes to syscon or the
driver core.

I'd still like to leave the original finding here in case it is
useful to the Airoha maintainers.

The EN7581 pinctrl driver obtains its regmap from the parent
syscon node through device_node_to_regmap(). If the generic
syscon regmap is used, its spinlock_t becomes a sleeping lock
on PREEMPT_RT. The GPIO irq_chip callbacks can access this
regmap while the raw IRQ descriptor lock is held.

The potential locking issue reported by our checker is:

  raw desc->lock
    -> airoha_irq_unmask() / airoha_irq_mask() / airoha_irq_ack()
      -> regmap access
        -> generic syscon regmap lock (spinlock_t)

This is a static analysis finding only. I haven't reproduced it
on hardware and don't have a runtime stack trace.

Thanks for taking the time to review my patches. I've learned
from your comments, and I'll be more careful with future
submissions.

Best regards,
ShanShanZhang

