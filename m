Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274AE606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 18:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tVeyjuVN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezfzR3EF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UbKGBeQAfZNJ2qNNxpWaRbgxq+oKoy6PHmox+fjvWxk=; b=tVeyjuVNzncTLF
	QhL1fF1BTJfO7VufgVN1DxCI2FpsaZ35+6ZK+UyniWEPQS1NoHihPdOlknjA4qo1N2EXEetUwofXv
	IX2gHrB5qbUgoA/JDH5cJJYnKVo76/MdpiZeqSTAK7vL8S3+8qRLKKyEXoRBQMZu+67ychxJvYz7C
	VwXwAfXhgbuuKCnd+UIXOtQzeQGk42pkPIEeKR6GAYK/q5gzV+yc/ziTI/9WQ7NudChlC83QV+eIs
	oIuiuGxPsXJEPJ43oEdEIevOyBsXb8HdFRYK9XPpaR8nzQiElVAIPMMA2b/EzeTwrbSIqd4X5Ldvj
	OenchVYoW/QmNWkCFnpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAOk-00000008S9B-2ePN;
	Mon, 14 Dec 2026 18:03:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAOj-00000008S8u-2Cl4;
	Mon, 14 Dec 2026 18:03:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A1968612A4;
	Mon, 14 Dec 2026 18:03:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279C41F00936;
	Mon, 14 Dec 2026 18:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271420;
	bh=UbKGBeQAfZNJ2qNNxpWaRbgxq+oKoy6PHmox+fjvWxk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ezfzR3EFKMysW2+K9yQlY/pZBKYcO4ZJo5qKSpyN4XmNpaaxYZm5iWoTWZk++hoq6
	 KTHAvEKtKDUFk7orLTacAuLhwD0ozzBNEUUbqRBcbZBqtq2ggxCsWrOW3n+pLwNWRd
	 Lu6+ajzy9qm7mezNGOJzvPsxajpr5xln3IWhPSKwAxkF9fCoZRYKUyOYl04AGs6i1/
	 8cBYwtwAqeBuOlaTzZgvRXnGehz5hWv0qelQO0DIkT5B0J/VzUKJkzX06xSswkvq2p
	 O3kF1vfNFAwEEH6UttOeff39qo0mVPAogEN75MA2fFr0fzpnANHlZ6p8wNUKXKSh7o
	 nOoznBgJ18R7A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: mediatek: mtk-btcvsd: disable the IRQ before
 unmapping
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261212092959.2753731-1-haojiang@stu.pku.edu.cn>
References: <20261212092959.2753731-1-haojiang@stu.pku.edu.cn>
Date: Mon, 14 Dec 2026 18:03:35 +0000
Message-Id: <179727141563.34690.247115751845033913.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=856; i=broonie@kernel.org;
 h=from:subject:message-id; bh=BcOD91o9ZW+abkYc7RsJr5fvmnZVPWAizPSVWuJOeVM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9Cv8ipaw/3Nw3eqhF9fqUP5fYNtz6fo6c5VVWj+j/
 px/J6nQUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIn8fMXwTyPyUHVgV+7sGz/S
 7L1XXr9x7WJFu+SpE2+O3GbhNVLdl83wh+v7yVebDutwaSj9zLsoYcDZ33c3k/+4jrLBiUvnD+/
 4ywoA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> mtk_btcvsd_snd_remove() unmaps bt_pkv_base and bt_sram_bank2_base while
> the interrupt handler registered by mtk_btcvsd_snd_probe() is still
> installed.  The handler is requested with devm_request_irq(), so it is
> only released by devres_release_all() after remove() returns.  An


> @@ -1363,8 +1363,12 @@ static int mtk_btcvsd_snd_probe(struct platform_device *pdev)
>  	return 0;
>  
>  unmap_bank2_err:
> +	disable_irq(btcvsd->irq_id);
>  	iounmap(btcvsd->bt_sram_bank2_base);
> +	goto unmap_pkv;
>  unmap_pkv_err:
> +	disable_irq(btcvsd->irq_id);
> +unmap_pkv:

This jumping over labels in the middle of the unwind path seems
excessively confusing, if we need to do this it's probably better to
reorganise the order in which we request things so that we can use a
single unwind order.

-- 
Mark Brown <broonie@kernel.org>

