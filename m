Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7B7606AF29
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mF4TbLpV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5smvQ7p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1SCrYoSif9bcAdQt2mv+uYALAj7KsVa0ZAKOVNP2pgY=; b=mF4TbLpVUCJn96oKlvv+tLqSED
	/SWJpgBdtDrN2Ya2kT8frG/geJzaJJhbtVHrZ+Ai5H6qNjqO4RvrbDRtZtyGVZzx6BdpSTZ8RuQNx
	9TAlTD1VJhR5zuS3rM4xbhfdPxhsM0iHce5pqIwierDK273/sdEdLBgvawUmR/s4FhUSQgczIodah
	kGq3fyRRuajB6W+QZrBjyJNLh4HQlxVbBmzCq7/Vn7yDHHlMXkb4c+bUHWHIKuIykXeyRNrrwJqyh
	tUwRM4OMm7X37jrdV9pOjxxXyZbrTJ9KHzC+PdJSFYxWLQ/lipqwKWkyhr5ftN0iMXObaBXw7yUXa
	IkSuu5KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22E-00000006nlY-1PwN;
	Mon, 14 Dec 2026 09:07:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22C-00000006nkV-1Rel
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B93B24468F;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6771F01568;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239271;
	bh=1SCrYoSif9bcAdQt2mv+uYALAj7KsVa0ZAKOVNP2pgY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M5smvQ7pTgAxFMGm5Q7kI6xhuBMp69Im3/ipb8qd1+sNpZbyRuSuz16U14kByaQBe
	 Bzf2sj0RNgBRCjeCFK/fNQhYpKO0kwIvFY2MlHbGmczi6ojUdci1luPq9ZbKu0uRds
	 EgT4SOGrUaCV9DeLGMv+xXSECuYjV75Iqfo3tESvxS8RM+qaWyDjfv9xy3jh/2YahH
	 06d42EcvjsZNAtcDDjVEoPia7dCQsLs9lenS16f5YFiy+47qPuq11T7zj8ZRxADmTw
	 1ngcbU6P6NpzPn0g3PrBYRCrJUk/2bO8y3hn+pxXcrSmuoxvObbDu9Hyw3QuRSlGeu
	 OYfoYThnzinbQ==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	stable@vger.kernel.org, netdev@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Lorenzo Bianconi <lorenzo@kernel.org>
Subject: Re: [PATCH net] net: ethernet: mtk_wed: init queues before
 requesting IRQ
Message-ID: <20261214-unbiased-majestic-puma-58d8c5@quoll>
References: <20261214082942.2497652-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082942.2497652-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 16:29:42 +0800, Yuanfu Xie wrote:
> mtk_wed_wo_hardware_init() requests the level-triggered CCIF interrupt
> before mtk_wed_wo_queue_alloc() fills in wo->q_rx.n_desc and the queue
> buffers.  If an RX-channel interrupt is already pending when
> devm_request_irq() returns, the tasklet runs mtk_wed_wo_dequeue(), which
> computes (q->tail + 1) % q->n_desc with n_desc == 0 and dies with a
> divide error.  Allocate the TX/RX queues before requesting the
> interrupt.
> 
> Found by static analysis; compile-tested only (no runtime test on
> hardware).
> 
> Fixes: 799684448e3e ("net: ethernet: mtk_wed: introduce wed wo support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
> configurations: no new warnings.  The patch applies cleanly to
> v7.4-rc6 (292ac9b693fa).  Not runtime-tested: the driver needs an
> MT7988 device tree and the WED/WLAN attach path, which this test
> environment cannot provide.
> 
>  drivers/net/ethernet/mediatek/mtk_wed_wo.c | 18 ++++++++----------
>  1 file changed, 8 insertions(+), 10 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





