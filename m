Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D13606A690
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 19:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iQcAf8Ae;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ycxb1hK6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q3p8dYvARI283zu2p0JZl1p8FWoGNg1yUCiKT/CSmik=; b=iQcAf8AeZsXBof
	jwD6WHfJD2JCVt8/UxHc4k1a2aycZb0PtgZSjXny8S9Ll4vRqVVrXdkta6vKJgCJyab1QMa16PRtW
	xptLfkGvceFUQyLipsw5KebNFFqgsoglzXOgOjorNeyIuDQO4uJbcr3tBosUSznZq61HtCl91S7tF
	xCoiqpfNpjCDtg7T6/YBjGyXgqcOCK5CfJLQB5j3vpPGNl44IE0+KkOJryqpiKuEezbCpgAMjhOV2
	NWb4l0Su5DQ21pXqqdG/lZpkwoZkzrRfr1WqgnO+5TxTyq0LqEFbmkLAE/n71KAXtAcJjEC/zECr9
	iAhO8bvtWYFbqDzzDr6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRvt-0000000E2Ln-1hpK;
	Wed, 23 Dec 2026 19:23:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRvr-0000000E2LL-2wqD;
	Wed, 23 Dec 2026 19:23:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 19A93405D2;
	Wed, 23 Dec 2026 19:23:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFE351F000D9;
	Wed, 23 Dec 2026 19:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053807;
	bh=Q3p8dYvARI283zu2p0JZl1p8FWoGNg1yUCiKT/CSmik=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ycxb1hK6oD6hdNaHQUzpVimZ04UW32GWnbw3X9tT+u/DVhah6B2+d8py3NqVV66xU
	 8MVtzLy7F6A9mg97ZxXASEu4dbPNOFNNvMKCuxx3XTaruflspxMaCYavyK9yfEhgco
	 fxJFnwB1c/dlflE22lizcRusDxGK3SfdFxIixwjctIcs5WlnFujXYGmHikWkXuIc5U
	 ww1LlS+llYg5Kr6TsCdI0VaW5PoB5FDUokrAKme3DLZj+cuTtWZ/tOTNlRcrUjiJ5V
	 My8xp0wztTmvI1XHRMqQx7rOxcShiamU+Wq6KDLsP9Dt09O8Nnc0Ps4M2ZOdTlQVca
	 U8VaMWZ7qvBYA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id A2A263B67C97;
	Wed, 23 Dec 2026 19:23:24 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with
 managed vmalloc buffer
From: Mark Brown <broonie@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com, 
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261217000841.23794-2-iasnezhkov@gmail.com>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-2-iasnezhkov@gmail.com>
Date: Wed, 23 Dec 2026 19:23:23 +0000
Message-Id: <179805380349.962067.9044932869973965875.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=broonie@kernel.org;
 h=from:subject:message-id; bh=z+mDIqvME40YkvboiftAv9UaSr3KyqzWvWpf3QtbHTY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ15NdMjo8orPiicuq/xISH3yRC/2bf74w4eXRFSRfTI
 19TJ9NHHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIkDbDf6e2g691DFfM2CAt
 ZGvhcTKiQemMp0zfw9IAofey7ysOFzMyfFAwEvKb/KEsPN+p+WXDo645Tz/w6Tsbik1Zt+Rezd4
 fXAA=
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> mtk-btcvsd implements .copy to transfer BT SCO frames to/from SRAM, but
> never allocates a PCM runtime buffer via .pcm_construct, leaving
> runtime->dma_area NULL. Because ASoC does not wire a .fill_silence PCM
> callback, ALSA core's fill_silence() falls back to
> snd_pcm_format_set_silence() on get_dma_ptr(runtime, ...), which
> dereferences NULL runtime->dma_area in memset() whenever userspace sets
> sw_params.silence_size > 0 (for example Android Audio HAL free-running
> BT SCO playback) or submits a NULL writei buffer, causing a kernel NULL
> pointer dereference during Bluetooth voice calls.

> +static int mtk_btcvsd_pcm_construct(struct snd_soc_component *component,
> +				    struct snd_soc_pcm_runtime *rtd)
> +{
> +	snd_pcm_set_managed_buffer_all(rtd->pcm, SNDRV_DMA_TYPE_VMALLOC,
> +				       NULL, 0, 0);
> +	return 0;

snd_pcm_set_managed_buffer_all() returns an error code, we should pay
attention to it.

>  static const struct snd_soc_component_driver mtk_btcvsd_snd_platform = {
>  	.name		= BTCVSD_SND_NAME,
>  	.probe		= mtk_btcvsd_snd_component_probe,
> +	.pcm_construct	= mtk_btcvsd_pcm_construct,

Check against current code too.

-- 
Mark Brown <broonie@kernel.org>

