Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E005606A33B
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tVq+tcai;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAFTfofg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=; b=tVq+tcaiAsQJQH
	Xi3UslfbiLlmmawptUSgj5c77eOSdtZc2PYUELW7KgcjlbF2zo8r6jHUaP52AIUywxQSasnHg578s
	Tyd0OTwcflu15KsxOINqUhvrQbfaecaR/WjVcTV+QF4in2S8ABdXOFe9rjleD30B2Ud4B3mU1pwSc
	I1p8hMDljQmtSElQHevu+UPR+l0GYc8XtQ2bxyoqBd57Wj1vSdfnEfLi5lPRCmDTdEt1qy7aFcT1I
	0b1DhekaqHVDNUx/iqxNwseGhR2NHtAFS3Gp++yWCleA0H7xk8wK/7oFJ/LjjdpyO56evrctY6Pyi
	az9PPTcnXonUJe51Hd6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvVv-00000005z6w-03Jw;
	Mon, 14 Dec 2026 02:10:07 +0000
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvVr-00000005z5p-3n6D
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:05 +0000
Received: by mail-oi1-x232.google.com with SMTP id 5614622812f47-53ec9237600so1185611b6e.3
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 18:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214202; x=1797819002; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=;
        b=MAFTfofgqCmJ9Ao+ftTa9g3oAFTfFeyUuXwuhPJl+DaRykn782tm+/MVfPDjWuSLDF
         ECAEFTU1fyJjkyojD3VVUmTzEIXPpE8PypZEGHBcj0LsDInEEiotay0bAz6luTSFGipU
         LmnpWWpFbOb7eev12cagkjxXGKFZW6Skmw2lO8JUoqA8BjBK42Ix99+KxYekgXtBuNws
         Ru/5dsEXK057b7xuMmIhBnUvvt5jxFJOug6NOOP1tGN8Vqat1lN1NE6HmyItAEgbPNZp
         nus7O+R1oCWy1GXE69IL7QQN9xoTvh7tx22HOFxybaEUc3kh+bh9VDYv7Em7RYGl/wGD
         ly1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214202; x=1797819002;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=;
        b=EBRs7Oy2omcLMddMyKUlkNV+DeUzW6L4bG/RhqmEzXsoIwGnJH00wZ5YCh1iZaG5cT
         Zwv5ep+T0myFTlFBHeqLtg9jXRJrNa2xAOLOiyssEBUuc3w2G/+ah1wAVa9Gixangwxc
         BLhVhtMXOGcq7j4kNqaT8GU2U2Ny5CI6c4kw8KfeW9oODIb4MMpz5XdQtW7NqahaX5XK
         G+0cIFbp/gTeubxVr3DsJ+kXUcmAodf4fCg54FRsUaRSxAJS2g6aoOSeojdBdNDQNbtt
         28RIYHe42pLQOnQPk62qhwE1RqXwsHljeOcLsWHZpCmqEwVoQPxJw9Lnlx2g0mpu+Yy+
         Pnrw==
X-Forwarded-Encrypted: i=1; AL+hErGJQDFt1AnM1h7nCDSv0ISOIvAj/qsclXVmlTgrLOT1CpI7DLDfMxQ7Grzd6SYuDXds8SnU5KiLzW3D+7T9/Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z8xtmdU0ff41a4E8xfplS1MD95OYUde4xaH9MxtUJwGjDycNYZY
	DHMIWYNMcLBVhdXa1o4yazbPgFUdm8jFFSEF6aX9sfdJgEQRKPAF0NOW
X-Gm-Gg: AZFdTZfYxvZOk1mXXmPiPrWJXqjIgchD1infyUrWaN2zbUFUd+mZE3QJhE6ywy52WwQ
	+lNsJSsnoD7snLz3CYoxf12tsEOFMtWus71ljKrMvEWzuWxPuRSgO78dzKjAPsDV267Y4qQyRtc
	NWuhls48xBeyGzSMOFsbJYR/8Ypl7thTqtvGZ0RFo+I31GFLqiSKLkt8kB3/KG16We4Z2pIQj6A
	aFCSgPyvPM1GCt8RKgymerfFYh0BRw9G0jOBYRLw5DQqoFDyUGMfzjW5m+4Bzc6328HOAnkVrPi
	dRtXSHx6v62MpH6wH3NIxTl85XWTlc/8kpj/eyNV3IG66FlbEmbLOCHHGJlF2PelsxCjjBunWBb
	33XNMbxxpLrzsr8bUiaLiBmtuQqKyAbx0270NnZ7xykrBo03TaMEkAmQ0p5pLKZ0vtnEaYCoonM
	duSstDhO/x4V1dBs9M4wx7DO0rMSXdScwfL7ypPxHFuC8l3lUXR+5Arhkrg3gcHtZItagQzkMcT
	brXnd05tJmfZM2m72tKVvIYkHRX3+o8+IQe7zYYoeSSJqSrgkS/FKRq/Bz2hwvqO0nESWUOS3x5
	VyQk8Y4maIt/ecLhkkfuWy/hy4YNHItSDyksWwDXA3U+KBN4A3rGeJTt/mqqs3mGwEVeA70CTRs
	Q4IYKTYo8PMIAVHBeiNN8I5U9qyZ16Q==
X-Received: by 2002:a05:6808:2219:b0:4c1:e6f4:f2c5 with SMTP id 5614622812f47-57fe97cdbb0mr6347071b6e.2.1797214202176;
        Sun, 13 Dec 2026 18:10:02 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7244c21sm4724567b6e.16.2026.12.13.18.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:01 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Michal Simek <michal.simek@amd.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] mailbox: Convert to subsys_platform_driver()
Date: Sun, 13 Dec 2026 21:09:59 -0500
Message-ID: <20261214020959.2367324-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261104113324.1634161-1-peng.fan@oss.nxp.com>
References: <20261104113324.1634161-1-peng.fan@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181003_948383_BDEC29E4 
X-CRM114-Status: UNSURE (   3.91  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/1] mailbox: Convert to subsys_platform_driver()
      commit: 0c86824251e7

Best regards,
Jassi

