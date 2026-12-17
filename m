Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22425606A6A8
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 00:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6sXkisa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROMVIvw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=snX+gDU7qlbDt6zfDnYpUPbQ+E4jn9PUVbbW+6VpP2A=; b=K6sXkisaZTVRowWQCErF0irxJb
	o9Lu1SK7sFJ0ejir2zlmia8jTwxa6AstIvXiEL6e4x4vavRUlmQKGijmtPTaoapfQUp25UiCuKEDl
	mobhfGSdcwvi23DpyzxzUKBn+xYvC+0MoNm3FqWvthQLnaMS9rXSNzcUVbIdf058REP6plU6RWcpA
	JXOrypC/NiCnZYgbi//fQMVPKnVoFP8hTfuZ3LHO5LCxE5trxrmTdp6lmwt32lxkohgkAvX3CXOQ4
	/RZsSqewpunsp9yWuWP1lZoRZ8r/qroaOUwwVP1a8uCRPwrLUliBgZozKpNVhMdETlNusdXITvLjk
	3HuPwHVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdz37-0000000FMGz-22wg;
	Thu, 17 Dec 2026 00:08:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdz35-0000000FMFm-3kTp;
	Thu, 17 Dec 2026 00:08:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F40B42E12;
	Thu, 17 Dec 2026 00:08:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797466123;
	b=CkQh0dDHobvHzCyfPZG4/maOnvck465gnoxVCQdaR1vIVrti+II6yWMEaM2Ln1Wzh0uF
	 CMrnk92v8skzT7zL3Dhgk9mWA53806fucWuqmisQG3VGrgkbb67nLsbzTqRJwtnM6esfK
	 TGCmA/IUeV5i2EOEDaYLSiZcbdHgCTL78rBpy3x/Xtb/wij/TrHpLwrYahw73vOh2COP3
	 15lihzAOI3ybIRXefBblNN24lZqqRiHzhRk3LKi7xwSeXr8FApawvKzvh8vYtsGSLgEXV
	 OyJbyNjCMmSDG7SkxwBD/s9dhFJM/g5JWFDgP7JLLUxcU8RhD9unQU5YTmIp5t8dp+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466123;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=snX+gDU7qlbDt6zfDnYpUPbQ+E4jn9PUVbbW+6VpP2A=;
	b=baXcN75qvTvUtB1DKDnkklpXTNt3tTS7HmObj1B/7LSZgGbl8vBbj1VYlzyf0HpUv4Rt
	 1zM1u54s0atlK4N3bC/nu2ufhJCaTF2X2mnLNVYhzOchrL25aaoh4shB/wji3kGxwY6Xz
	 ftRQut+mohhxqFuHOUa+yoS/kyHqR1/62Lkl2QOPtaxew0WN3u+qI3dzHLxa0DxtREDp1
	 /Wt6W49/XBYdhs994FOKWVR2n8iChVZK/FqHG1/vNTf3XsmxMaPqVrUhIb6UmRswfYzh3
	 MNn0Nes44Nguc68pVgO8LRKbtnoUzQG34xooPC04dWtYL2tmejpEaatXjUOChz/RfTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E85431F01570;
	Thu, 17 Dec 2026 00:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466123;
	bh=snX+gDU7qlbDt6zfDnYpUPbQ+E4jn9PUVbbW+6VpP2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=ROMVIvw/Zl+OLFzceZl04CfnDJlAQEAVHfSa5CyPpdRfgiW1siWHzhDW2W3/2aCLU
	 MB1lloiihAylCmhOtBNn2rycwIlHBR18w7UqyB81QUnD4cCYd7bfP1KVv6E63+UhA9
	 0leIZ+uvkCGGhOR7WtbOauoFM2/35EfYgZ3X5CWWvVEg1BIm5uYbQqKncA0nWI/+HA
	 P0Oc5IJpFwuNP7529sb5mZNVKMybgDhe6q2ECMs2JmUT67CzKN6B4i++1fCp8fBBrp
	 KsJkXwSdwBhYfCzGU8lh9X82QxwHXcSKylCVp2/qCFk/vVZimbJJLJWMOmCjJK0Rwg
	 dN90oNflAfx2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 730AB549A0;
	Thu, 17 Dec 2026 00:08:42 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: perex@perex.cz, tiwai@suse.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, linux-sound@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with
 managed vmalloc buffer
Date: Thu, 17 Dec 2026 00:08:42 +0000
Message-Id: <20261217000841.23794-2-iasnezhkov@gmail.com>
In-Reply-To: <20261217000841.23794-1-iasnezhkov@gmail.com>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797466121; l=2973;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=Kd9q7kOpWUlxmAWb4eTUU+4IKNR/rPSTletaNSOT7I8=;
 b=g9DIw67VBD53ssTZ0X8PYuh2AFPXbdmrBxhFlhtUd/qB9H9eH0YMUKoMoM6Lj651dlxA8KvnF
 DkYooz+mL+qDkk0HPHn90fCiF6QNwkEdI/4gY63VdRG60/NL6AFYVZg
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

mtk-btcvsd implements .copy to transfer BT SCO frames to/from SRAM, but
never allocates a PCM runtime buffer via .pcm_construct, leaving
runtime->dma_area NULL. Because ASoC does not wire a .fill_silence PCM
callback, ALSA core's fill_silence() falls back to
snd_pcm_format_set_silence() on get_dma_ptr(runtime, ...), which
dereferences NULL runtime->dma_area in memset() whenever userspace sets
sw_params.silence_size > 0 (for example Android Audio HAL free-running
BT SCO playback) or submits a NULL writei buffer, causing a kernel NULL
pointer dereference during Bluetooth voice calls.

Wire .pcm_construct to call snd_pcm_set_managed_buffer_all() with
SNDRV_DMA_TYPE_VMALLOC (size 0, max 0, matching other ASoC drivers such
as cros_ec_codec and rt5514-spi) so runtime->dma_area and dma_bytes are
managed on demand during hw_params/hw_free, drop the manual dma_bytes
assignment in mtk_pcm_btcvsd_hw_params(), and remove the misleading
SNDRV_PCM_INFO_MMAP flag since the driver transfers PCM data exclusively
through .copy rather than an mmap DMA ring.

Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Found and drafted with an AI coding assistant while bringing up MT6789.

 sound/soc/mediatek/common/mtk-btcvsd.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index 19329dd..f7d5988 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -850,8 +850,7 @@ static struct mtk_btcvsd_snd_stream *get_bt_stream
 
 /* pcm ops */
 static const struct snd_pcm_hardware mtk_btcvsd_hardware = {
-	.info = (SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_INTERLEAVED |
-		 SNDRV_PCM_INFO_RESUME),
+	.info = (SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_RESUME),
 	.formats = SNDRV_PCM_FMTBIT_S16_LE,
 	.buffer_bytes_max = 24 * 1024,
 	.period_bytes_max = 24 * 1024,
@@ -909,7 +908,6 @@ static int mtk_pcm_btcvsd_hw_params(struct snd_soc_component *component,
 		return -EINVAL;
 	}
 
-	substream->runtime->dma_bytes = params_buffer_bytes(hw_params);
 	return 0;
 }
 
@@ -1246,9 +1244,18 @@ static int mtk_btcvsd_snd_component_probe(struct snd_soc_component *component)
 		ARRAY_SIZE(mtk_btcvsd_snd_controls));
 }
 
+static int mtk_btcvsd_pcm_construct(struct snd_soc_component *component,
+				    struct snd_soc_pcm_runtime *rtd)
+{
+	snd_pcm_set_managed_buffer_all(rtd->pcm, SNDRV_DMA_TYPE_VMALLOC,
+				       NULL, 0, 0);
+	return 0;
+}
+
 static const struct snd_soc_component_driver mtk_btcvsd_snd_platform = {
 	.name		= BTCVSD_SND_NAME,
 	.probe		= mtk_btcvsd_snd_component_probe,
+	.pcm_construct	= mtk_btcvsd_pcm_construct,
 	.open		= mtk_pcm_btcvsd_open,
 	.close		= mtk_pcm_btcvsd_close,
 	.hw_params	= mtk_pcm_btcvsd_hw_params,
-- 
2.54.0 (Apple Git-157)




