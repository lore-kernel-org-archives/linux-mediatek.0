Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B265606A326
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 09:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wNjtyCiC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0lh17OR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=; b=wNjtyCiC0hyNyq
	og7UMbwZB0tsUruorqDk3OhTOW6IlFoLSF/j/b9sVEjtqFpz5kK67wGhY6gCm8hXLU+tmP3sdDKck
	YHmsky4kdaFh6ShBih+lms0/LS+G8R8Ade9Y5HKHB7OyiCYYXG30lrbFrfGiSzWVz93JD63HofoLe
	p5xnxjDOprj3w7h9/Lhjlzw9aaMLWAgY2114DPHNPvcxa4wp7pd7mW9Ugg8VAZImsPeuktYj37CpR
	6S/WuDQXoHvLlF4IP4Pw5OFmAVT0CLxQomBbUCghZSSmpNDGjLWLXdsva++UoRqO2208nuEGI6B3Q
	Fj4E0MKRK9wNzr5VTb3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHw-0000000D8tl-3hsP;
	Wed, 16 Dec 2026 09:27:08 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHu-0000000D8sK-1ZbO
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 09:27:08 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1131684b3a.0
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 01:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413225; x=1798018025; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=d0lh17ORDKRku3959ZgVBkCGtRlHiUb9qjnrbofS6ZiAt40QqBGDGVLqXgc1HLz5NS
         X3U+HgPKiwqvgysSuLioRDaPenzKfpp5oRAfxcFW0vdTrmVrZ8DtZHZSIm+FINPTyxKf
         AcS7FbhQSZp3TFANhcW+pZ4+ucVYfLRk+trr8H/gDfypxmvXwAWtb22B2lLUhF6HrC7Y
         fKycXxN/fsn+oZkng+UwkmG/hHqYjgtizTfCIOR+3HB0chOosabe1rxV6F61YodJdrL4
         OR8c85khc6D/DVHZvR2isLhhiZ+592QkGa3kD0Yp9tm4qq/lrUIZBVCFbsnF7ZO+6pBi
         gqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413225; x=1798018025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=daZdLHkzFLvbWlRh6ydTXBskXn4XZgrO3LIJxruE6n6+wpEZXqTdiHc7TXEJaQFhfz
         kX6eCYW4/ma48QCSCe+bT/Wmws8wsHyIv7s+6WUT/hsAVySCAQHClkjOpijic85mN0y9
         U1Z0HPVqZh97xBlNWRxxFULQFvCBF0R2z1XkTFHLfrntUBIOvrIG7OoMECLBuBpSkQWj
         vmJKCGB2B1xoYQsL/4ru4yRQFvjbvOmkyyYNyqofI+3m/0llfoepJeWSv4B4VwbACCL7
         lBGIzvtlUb2SUkWVPoDYImcMJZ/xcZ9UNP8wqlbPxvQIkYXwSFkE0fe79Ia9aJ945/ag
         ewaQ==
X-Forwarded-Encrypted: i=1; AL+hErGkyvAYJgFgVJHsPw/f+jy77rHclIpnUQYHd17z5vh746UuFVJVLuweKnZsOKvv2cxcoMhwnfcKPiPEPcF6zQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH/BPD7v4ofRw4J8hM6PekyTuGCoZbbsk+P8LgKeXKFvzJq/APm
	gjMC33WGZkFpabfo22rN9DCNb8bweBS40tGwlROr6PDEpsJHgOKfw+0g
X-Gm-Gg: AZFdTZfrFPCR+pPpXCSUFOM6W5WWaeJDu0QD+dSEPOv+9iBsReSRs4J2ewgXRwwj4Kr
	kgguUM0kNpdEPOS8tRjJ39qw7J4o6Z38z6T5WUg/8lQ0zOYUz6gPTf62fr/acdiBbvEu9x0GCm5
	CiFjAE9Fz15opZRUJhu6s7O26mRrFawoaEQhTGnDaRJljI2Exu8karlT6tmIezx7q30MoQ7R2ZM
	Q9QjZ82Pq/QUacw8o00ukOOK5kwg01NpnfVC8XgQQ2ZJHKlm3EmdDqt3nxurTomRUedhZX2VLKn
	6fwjRNzrF0kXl3IROBbQlyxqyh/ST6kK2gSqePJkuEO+ylw7nWxSyVHVH2Vw+HS9ZziLeHLeitJ
	O/0YRkbODBsVYqWFVQWXQqbNGbeuAUlxpuWybpz1s2TTFNS4eP60Mda+lehTEzZ88nkHlDk6suH
	si68eJ4q6qbOfpp0EUbfVEvTHLHjBqbocrqZvy5bUfALp/0RO6qZuuzOLvNrRju6ZvEXs5UuetZ
	VnGsAc0Azc2oLLsfy9uYwRAtzlxoBGIOXLMhEK6d6ajFom9PUQyT00mLy6Nd0bnuNMyuj+fvQC2
	CxNu/TLXXtgEbvVP5gUsXPnXF36L0O6n2snfjj73nGK9+i30HWdKriav/qmB
X-Received: by 2002:a05:6a00:4f8b:b0:8e3:b266:c75c with SMTP id d2e1a72fcca58-8f0a3519981mr1436961b3a.50.1797413225315;
        Wed, 16 Dec 2026 01:27:05 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm4633286b3a.20.2026.12.16.01.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:04 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:26:41 +0800
Message-ID: <20261216092641.126201-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com> <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012706_415811_7F2BDD12 
X-CRM114-Status: UNSURE (   8.81  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Thanks for the review. I posted v4 as a new thread with your four
points addressed:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

On the Kconfig question ("So if we have pin control we select sys
control? Why?"): the select is gone. As you suspected, the provider
already defaults to y for ARM64 ARCH_AIROHA; PINCTRL_AIROHA now also
defaults to y there per your "otherwise make it", so the select was
redundant.

On the registration: subsys_platform_driver() as you suggested. A
plain builtin_platform_driver() registration would happen at
device_initcall level, the same level as the pinctrl child driver, and
the built-in initcall order follows the drivers/Makefile link order
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap. subsys_platform_driver()
registers at subsys_initcall level, which is strictly earlier.

That ordering also answers "Have you tested?": no hardware was
available, so there is no runtime test. The children are created by
of_platform_default_populate_init() at arch_initcall_sync time and
have no fw_devlink dependency on the parent node;
device_node_to_regmap() silently creates a generic regmap instead of
returning -EPROBE_DEFER, so the provider must publish the raw regmap
before any child driver registers. PROBE_FORCE_SYNCHRONOUS only guards
against driver_async_probe=; the probe maps MMIO and registers the
regmap, so it never defers.

On "This never is removed?": of_syscon_register_regmap() has no
unregister counterpart and the publication is permanent. An unbind
after publication would free the regmap through devres while the
syscon list still references it, so the driver is built-in only with
suppress_bind_attrs=true, and the publication is the last step in
probe.

Best regards,
ShanShanZhang

