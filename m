Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2645606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 19:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M0zInl6A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsurgsGE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VBLt25bXWSRE0zhXAEG9YZQzJFwuBrSthlz7QguqBTQ=; b=M0zInl6ARD/LNM
	N4FAs6/J+MpGIhTdnY5i6Un4S1VOJlE9Z66dDaZ6o0EbN5IMFRY3M065mgZiRuU+ZW3n/e5b/ehZi
	NPgSzxKf/8iZ6QdJ2YeNReni9WYPVootBs6sIuE2WO3sCDCI7YL+0ZdlFwTF6sFkKw+dJftrj/gpk
	HaQq4lBOUcZRpSNAwZrfz9OV5jG0S6BuK6aujtzjDmyuOVFZWLsQyZUkwc3Q6ioLTm2GKWepAVsbY
	0bCyoJA8Ifw3YHlHOUQ8z6Ullqq+9azLzHMjwuaI+wlW21wUF81RAWzNIHCPTToqdbfqTeOC697J3
	yEVUS9KuEAIfRMdeUWLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRwD-0000000E2Q2-2RRQ;
	Wed, 23 Dec 2026 19:23:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRvs-0000000E2LU-2cVR;
	Wed, 23 Dec 2026 19:23:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B458861268;
	Wed, 23 Dec 2026 19:23:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B84A1F000DA;
	Wed, 23 Dec 2026 19:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053807;
	bh=VBLt25bXWSRE0zhXAEG9YZQzJFwuBrSthlz7QguqBTQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VsurgsGEisWBnisfEejoOp3HL7Ilk3jtds1fgGZc/iehFGOfYsewRSOurckhNIEPa
	 1Fv38rAtZ2NfuYaWqbETk1us2I4Z+Svfh95n7N90RLVBnv+G8xbGJp4fF4l+Kdfw8N
	 OoPneZPYWu4D/Mol7HNeOezOWYDNFF5jYqnrYsrdmVNCUjl7Tvmq9vV+WQAuxMsT63
	 hutmijeqNW3Whf7xCNi463elMhq3dUX6szt8BrO8vut3EFsp/+m55T6a+tPA6tEGNK
	 wkoOLOKEo/y3nk9YDQFznnuEBKz4ibuiK9CgBtjrsqkOgmqnIgtjI3uzdAbeWWlg5n
	 YNCnroov6Q8hw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id A3B8F3B67C98;
	Wed, 23 Dec 2026 19:23:24 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
From: Mark Brown <broonie@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com, 
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261217000841.23794-3-iasnezhkov@gmail.com>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-3-iasnezhkov@gmail.com>
Date: Wed, 23 Dec 2026 19:23:23 +0000
Message-Id: <179805380349.962067.12850616260889876947.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=872; i=broonie@kernel.org;
 h=from:subject:message-id; bh=IsdafGA0EJvEd1XNmOGxdo6/1k0zDy2HVWPP/X3Rwng=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ15NccXrxdRP0hh8ThJbaPs+VMLbL3fzOVWVkhOftc8
 Tbj8FVrO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRe7MZ/kdKPrG/n92qt0dl
 Xu+mbB/3SV8s/J61vdqidV8hYd0qIT5GhoNZx41lHmh9aq9qmvHAjOlCZ2vlLcZDn17YLL3o1CR
 xkBkA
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> In mtk_pcm_btcvsd_close(), mtk_btcvsd_snd_set_state() only calls
> disable_irq(bt->irq_id) when both TX and RX streams have transitioned
> to BT_SCO_STATE_IDLE. When one stream closes while the peer stream is
> still active, the shared BTCVSD interrupt stays enabled and an in-flight
> ISR can dereference bt_stream->substream after close clears it (or after
> the substream is detached once close returns):

> @@ -890,6 +890,7 @@ static int mtk_pcm_btcvsd_close(struct snd_soc_component *component,
>  	dev_dbg(bt->dev, "%s(), stream %d\n", __func__, substream->stream);
>  
>  	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
> +	synchronize_irq(bt->irq_id);
>  	bt_stream->substream = NULL;
>  	return 0;
>  }

What stops control writes scheduling more work between the sync and the
stream reset?

-- 
Mark Brown <broonie@kernel.org>

