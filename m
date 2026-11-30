Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D897C606A329
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 03:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2HPAQN5l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pogkkobn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=; b=2HPAQN5lE9G0eURtiS+xtcZcNN
	7RFB7iljoRJj2YPG42mWYblcoNWnE6Vnl7dqrZ5oH5cSWAHoJ2b1dHMQz/5zqfaNz1dUnJp/78l3u
	FRWzcB2cdbD6Lweud9lMHxhemtVxOdN44pp0d9Z+l3DgnKugPi6fxTnTMc3DgxJW3x58yYmLeEbx6
	IzlgE2Wtyp+Bo4/QZm6tmhjyUDnMMRSDFOpgDg93f6ZlpTzUHTNMvyB/aNoc8QLS2qMkuM5az+2cC
	7yD9iUFFgjctyKFyf2Kp/Vr48fyZo2ok4mZx3o7y1amVLpW1w3O8eU4w7w//ywl6jIYzGHYUt0yIZ
	wO8/J/rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsKK-000000039kl-1qUW;
	Mon, 30 Nov 2026 03:45:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsKJ-000000039kQ-0bLA;
	Mon, 30 Nov 2026 03:45:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12A9C61B2A;
	Mon, 30 Nov 2026 03:45:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44EBC1F00896;
	Mon, 30 Nov 2026 03:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010313;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PogkkobnHydn2gf7QiA9XC5y3yVoIHBejSnxE194A8ooZ5nm8yHQM4BPRjZOgtXxN
	 67QyWZBuVBayPzWr4tPGo6nW4L8OBV/fmAmlhz35mizF5ydY85Wj5oZfytkeWfWy+0
	 jMLp5c6fXwSc2cg77dzJ1nJ2ysf8Ob4TrLxW+Uc3Y4LwM58YeRHxYvuU+b+eaqh6tO
	 HvkDhhVZtrpeYLjLl2XwFWgnLIC8rCiEIekc+gCVKlp2YCzlr0eb1F8L8O0zkuISrd
	 g7+sZ7Qaq0sW58KWioEpeoy+8aASvG3b2KHVcvlWYeUIjWk6aprCM0WzrJ6B9rAFnp
	 Pe4lgJF0riFRw==
From: netdev-bot+sinfo@kernel.org
To: Faliang Wang <faliang.wang@airoha.com>
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net 0/2] net: airoha: fix NPU mailbox and WLAN initialization
Date: Mon, 30 Nov 2026 03:45:12 +0000
Message-ID: <179601031281.3305.7808189251402197179@kernel.org>
In-Reply-To: <20261130034106.869059-1-faliang.wang@airoha.com>
References: <20261130034106.869059-1-faliang.wang@airoha.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

