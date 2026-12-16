Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE63606A324
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 09:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pmMWy03e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fx3rMKsq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=; b=pmMWy03ekedsmw
	dymb67e01Af07ZC0qtOdUpkEaZC41Af1XLeDkNoW7XNxW0WaZARevapfde8qP80TlX9EAoV/y58hX
	sAlQDkolHyKDxUxlHpgUREarePB2WNLOCjHetHPXe6H9/3i65yDWyVYsUEcPNmmbNU3AUPOdJGIK6
	lopGRRBZ/Se2r5F9yS5xSYwxvi6Q8AvBZ5gsPDtmZzQZ1+Sy4pS4jb5l06A2OF+G+oDoUyATSzB6k
	lr/aDAlv0RWfSBT5Aap3JpQ2m+QrO7We+r8L2Sgqpyj1hVXpv8/xcEqoXCHZk9UAsRbvt+q+M2ba/
	0E6lojuo7MRu5vZIIUpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlIG-0000000D907-43OG;
	Wed, 16 Dec 2026 09:27:28 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlID-0000000D8yD-3Atq
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 09:27:27 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso955203a12.2
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 01:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413245; x=1798018045; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=Fx3rMKsq2UsWdgUi/jPyUvfz2LR1fotnpy8YHjxTa3e6P/6SO24EGzU95y/r8BJ86I
         6GoeP3rt3kUeVmv+9EO1ThsLBnjPr39ulNaDdi+dom+hSyatPT8hgmNgvV12RoaQhNNr
         h52iBxHZTzQOtuFk6IU53bgeYzz4nGopPLX7SlP/HxJnjJ/mVqlOKJ2p9kz9EISoHhZ8
         oNpVPtWHYO+Qga8AX1ZmuYrJVlrO6Zg3bUQ7Gqw/tEn2GxefE70XwPpbxHPRvt05uMJy
         Rdcpf7ofI/EB7URuKH6ZXqCi0ufYXMwdTugaOXNggLQtijjgiY4wINGJA04skTbKgy9v
         G6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413245; x=1798018045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=zQHJ0aFeGPOxRCcetrjJ9hi5bqr/7/L/41ZWjZ11qQcMGM+EPOz8MbbsaT5gvKtQxa
         OHeN50YPvawsj6HxQaBLYXR+DcBo+iNFs70LpjOSOvSsIlblQij9b/6q1XuBDDhJ23Ob
         u3C1Ftr/j8VSbe08Pm3PQnqx0B+sTCqviwPkOBqAZK2Y1KJvHtv1GkQDbwDz/NLuUS2K
         4TGsi9oR2vgPOj+aPhzLphXAP9JKDTYfl14v7x3JTgaAwo3Dolrh5F8R1wAIJbSPsMOQ
         Obe7Cs7ke883EIB8/vWW6i26JBZ55ElJ9h66o+tuVrRqj3gnBBTZXcsVL/pBDke7UE/9
         Qh8w==
X-Forwarded-Encrypted: i=1; AL+hErH3Crny7Q9WIL7hVy3SqjmRnyd4onfUyiaYdg7VzrPCSGoeRps6PhUqJKiNhgyS3zReOad8zYyvcs7p7oR7PQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEKIqD8f6KSHQbPvptDYOu3o4eMTBmexIU+vuXQKiZcI+gCo3Nc
	2yoMk/puWrA0Tug3KBAbZqP6TngclZA7vxDfR6XFY4+guXM/meEAjNqY
X-Gm-Gg: AZFdTZfoyPkC4KqJHZmEOgPekUbqydfsfZXXqRKquNJd1daeZZ9+eTSYo7qxiCAynBE
	eSe4kzHnD22ljNzSxm1clRDpXYl1fMj6r3GdIuR2CA5MQ1Z042cawjlnWWTpzKqJz7MM7cyu2s3
	s5vnd1fD/xYmujnXYcKBmZtkyPxsBM95KLMq52Zb4wuukR/nhoo7R1m84XClmvGkrhwYrsGvQ9y
	nNHn0EInPatzoN2Q6nZzR90kplV2bsqUT7xUljv8lhq+/xFhOl3NM9FlyZKrz5zilmb1V9MHiqe
	4atZG6h3Wei+DrA5x2jdfR3JLICwZnLsGhLa7RH/15lpvhiWEoC17WMwf7yUtw//D20EaL8A1a1
	xDYOrtPH87TdK2Z6mf5zZkA5o+sufNNrErFipgRY1Ut8CI9qTLhZvi+X4kflbJ9vA0JlMLH/T6S
	NvnGypAtHSsQ/Gh95r8uV38uwiEgfD7L3805yZEaHP0jwzBtuGgJX5CSibg8AOARtfzgKgyyJY3
	s+ZmEmOe5IARDMSIGrkTnT7EJA8N6kucg/NhF6MPYgH8/w8GVyWZmq70m2mZk6Rxjo1sNAR7EqR
	w4ltrcQ8pX1Ci5oXLvb4FqkVjkcYQaG7xhlw3vBKUzrN4NOGomEnz/D53In1
X-Received: by 2002:a05:6a21:8201:b0:41d:5a39:ec09 with SMTP id adf61e73a8af0-42831cd2de6mr2063361637.89.1797413244758;
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7d1c1sm1823133a12.22.2026.12.16.01.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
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
Date: Wed, 16 Dec 2026 17:27:05 +0800
Message-ID: <20261216092706.126264-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayACBAA_RyujMvu7@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <axnG1S3C390grrCm@monoceros> <20261211051729.542007-1-shanshanzhang711@gmail.com> <ayACBAA_RyujMvu7@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012726_008656_1D1D131D 
X-CRM114-Status: UNSURE (   5.44  )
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

Hi Uwe,

You are right, and the tag was my mistake: your v1 review only asked
to drop <linux/mod_devicetable.h>; the provider design was not your
suggestion. The tag is removed in v4, posted here:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

Sorry for the confusion, and thanks for catching it.

Best regards,
ShanShanZhang

