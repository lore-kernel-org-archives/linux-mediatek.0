Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35B6606A683
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 00:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tS9obcqY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjkmcJbd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lf8rnW/2Z7qMCYUOw/avtr9OYDqW5P0NrI9aUHLZ0eY=; b=tS9obcqYk/z0c2UOsIYM5u2nQs
	ur1iPPHenR40R/iUX1/M442We5iz+xVI8nouu45thdw47OYTROw2K5p8mNtqwG9+dNXRES0PGjTpR
	MPNGbtI07bnzC9c8kk5WQc3NdTI2vwatGgKPoGIdwFm2PL9veOwTqJ8Li728O34/FTyefBpALbqho
	lhCHwTWgzfsniTJePHrJ6f2ZO8yEFEbab0/a6FR4azD6zXffAkawwuFzzc+h4fG0eZ8LpUVvEZG4X
	BJNzPKAIwGDQpVm59kbcBy7np1+dkS6X851dx08baoXYGSIBDN+kJj8Syee0gcXDL/+lJZeYhVmje
	XxxN5UpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdz3K-0000000FMNU-2jMe;
	Thu, 17 Dec 2026 00:08:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdz36-0000000FMG4-3QgX;
	Thu, 17 Dec 2026 00:08:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F2AD460CA2;
	Thu, 17 Dec 2026 00:08:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797466123;
	b=0v4YsiAtGPexPr+ptdImpcERW8isbDM7dQcxonRYSIES7eXJqldilHCKR4CxXAYI2MrD
	 2WBsMr1VEPreP93fT43qENN27uQjCgoIUcHSZDoLFc7XYiN/eTrlUEbsSkbEyzeUh/CDa
	 MdEUWCpWUJhPTd1DUA/rx4oc2iWGQ7GpgY/TLkiRnIrHLN2/oPk3usS/sBkoIryv6xmYu
	 /xonyVlJHrWxkAgNIMzkPL+mxoTnB2tokv9+MXB68BWxMVBQ5vnp/1tnB5bWYjBukMEP9
	 oJDrQuLL4Nm3j7hVl6oo1M00/YX8V3l/DXz47ZR8kEyS0WhWTxi8eR8m9Z5k5imro3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466123;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lf8rnW/2Z7qMCYUOw/avtr9OYDqW5P0NrI9aUHLZ0eY=;
	b=3ajKY5d3iovEIUxCH/RBuIoRVkxU1vivzhPao5JEzoJkRozoy7Qr6gb+hXnil3FYDDc4
	 AC281Q2sepimKtQALTEQHlyDeEbJF+00xOWKYqd6iKC6BmuGmtazsETqgQFkrxMy7KZbh
	 HLdQXrRiow4WKxrA2Ca8XFl+nTW8RYY+1Uc4DGMeS0SJ6dNYC1GRDfeec7A+3k0F4jnMV
	 u5qJV/azDcEezh90+O29kzaifC0exgj4mOkkaj5P8is+EvaHzayffcLT4YEafe9EEzfaK
	 jd/tvpsPeFXtRIJ9wW7XWvi3vliSt36zLr25QZOlu66WStftwaPXCHvXVuA6jWCrurg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2992C1F01569;
	Thu, 17 Dec 2026 00:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466123;
	bh=Lf8rnW/2Z7qMCYUOw/avtr9OYDqW5P0NrI9aUHLZ0eY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=OjkmcJbdt7pbkMVn29PnX8V3+I6QefTEJoNjPfJWQgyn+CjM/bL14gOYCqRXQBuu5
	 qwNv8RbaZeqDBLTAlJLXh0le1N7iG7aSnkIMWB+U51qw+AESj7wVazAQx/12PAchb/
	 bCJQFvyGatSXPba8JI7tWbN0niEo1xoRUlU/PaArxoSVC4pUiUUZ+01O4/e9QzazIj
	 8ecd2cIuAopoglqXubYJEhOQv0CSkMJqZF3NwxvdcqA8uG6GaRNTOJKlSldzuPnYMU
	 rQGaDJIe6giKXICOMD31eZUV9tYiU7MEMOi1FgaU9ect4kUSomCdsElCQBNzcxy481
	 btlkW74HpJBLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA6D7549A7;
	Thu, 17 Dec 2026 00:08:42 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: perex@perex.cz, tiwai@suse.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, linux-sound@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
Date: Thu, 17 Dec 2026 00:08:43 +0000
Message-Id: <20261217000841.23794-3-iasnezhkov@gmail.com>
In-Reply-To: <20261217000841.23794-1-iasnezhkov@gmail.com>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797466121; l=2130;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=lelDLpYY+xoU05MR7UR1IBgswXKA6brC+8a0sXV70qQ=;
 b=tLYR6jgDket91C5vqy34hX1MdPnaY/zHMg0TT9VhF3er2OEerrxUYESgrd6Noqf78sRnIz4z6
 7zaczk+lOnQCSoPdldLWrz7Xy92MEN8a2MeNLONUO71A+LBDu73mhcF
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: iasnezhkov@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ilia Snezhkov <iasnezhkov@gmail.com>

In mtk_pcm_btcvsd_close(), mtk_btcvsd_snd_set_state() only calls
disable_irq(bt->irq_id) when both TX and RX streams have transitioned
to BT_SCO_STATE_IDLE. When one stream closes while the peer stream is
still active, the shared BTCVSD interrupt stays enabled and an in-flight
ISR can dereference bt_stream->substream after close clears it (or after
the substream is detached once close returns):

  CPU 0 (close TX, RX active)          CPU 1 (mtk_btcvsd_snd_irq_handler)
  ---------------------------          ----------------------------------
                                       if (bt->tx->state == RUNNING ||
                                           bt->tx->state == ENDING)
  mtk_btcvsd_snd_set_state(bt, tx, IDLE);
  /* rx->state != IDLE, IRQ stays on */
  bt->tx->substream = NULL;
                                         snd_pcm_period_elapsed(
                                             bt->tx->substream);
                                         /* NULL dereference / UAF */

Call synchronize_irq(bt->irq_id) in mtk_pcm_btcvsd_close() after setting
BT_SCO_STATE_IDLE and before clearing bt_stream->substream so any
in-flight handler finishes while substream is still valid, and any
subsequent handler observes BT_SCO_STATE_IDLE.

Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Found and drafted with an AI coding assistant while bringing up MT6789.

 sound/soc/mediatek/common/mtk-btcvsd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index f7d5988..71a9e78 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -890,6 +890,7 @@ static int mtk_pcm_btcvsd_close(struct snd_soc_component *component,
 	dev_dbg(bt->dev, "%s(), stream %d\n", __func__, substream->stream);
 
 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
+	synchronize_irq(bt->irq_id);
 	bt_stream->substream = NULL;
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)




