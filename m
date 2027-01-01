Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF99606A6B1
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 07:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vC3JgBwo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2GbYzqE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s13mP+zjZdF6Ugw1esXyClxsLpr9pD7rmZSqrhRscoQ=; b=vC3JgBwoyEDXFk2OewggOQeC/T
	6hcUNrLbsWmFV8WrAuX50jEmvfiwBfd40pKKe1h1m7+nPu+d6bxtRbXWucISFUH5VeO7/LkrUkAPp
	tdLQJA3e9z60Ou1wJKeCETMLmYBXgw+52a9yWmKPYlK6GD3idSPw/sxWSSgdi/+oIASXFKs7N74mQ
	fpaqMrn4aaAmMnztKbfFTK6rrNnGVoKS8GQJHqx+WC/y+fPMJCv8OEE6lebfAr9iMZB7BPbhppvXT
	I6yee99kLD4RzmRXTKkcIs8ZS6S1SzT32fC/8ImgYCKX8n02oxF5DgXSqGMQRnioOAwJPAt6phvir
	ETH+/jPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjWw7-00000000wIb-22F0;
	Fri, 01 Jan 2027 07:20:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjWw6-00000000wHS-20Hp;
	Fri, 01 Jan 2027 07:20:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E686C60622;
	Fri,  1 Jan 2027 07:20:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798788025;
	b=3Pw6uME//vFChsQCB2BvqzWgOUoV3/Fm3HloUB54F49uCD7PnEKhQnDCRzUmc7cznr0A
	 OYXwJHCQKJOmQNWCm+lsnPsoNKIrq3c5Np5dLNej5f8H/wI2RpegUu112b9i6D3sBTKUs
	 NOuzpLGS4dNlwORnCLkXCYNBBHcjuviEcu1dYUC2gvm6NFnTgN+nVjzgfolnSK4+l48Ls
	 4KwESR09q2f7ihVtJgOcUTDw27QPJwDlvTVrvvoGqNu+N1LTrjBaLaQAc5QFXLLgB6aZX
	 fxquBDcPy7L4qc2Fcq4L1j5W/SbgjwJDt1eEnfz8D+zIAl3DUEEKDgGEZkM/RfWrPng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798788025;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s13mP+zjZdF6Ugw1esXyClxsLpr9pD7rmZSqrhRscoQ=;
	b=Bw7/OAND4QEntuzMvTR+pVHUj+Zd2o/c2HF0ZqccsX5cnU+K/EGjfXWnH+hsIWQgP4aH
	 Fe115StR2kL26XE/kQJuTNxQ9nRDZui+YsbTfc7zzNxrJ0Wn86r3I44KdzwHMB52rcxkp
	 jErj3H8u8+Lh+rOYjWpoVSzJwzCSE0VvLIUOapkYqiPDcaStP04j2tIbqM7svQXIwhMc+
	 GOyQMfV7Z6H6ejJoq8aMQL8kwKEDtidVqCjbUPug0XqzDZQOkozsL6m2YtH2VpTwxJAFT
	 sxjI8XXO5lX1j0lvjNedMdmkHlucAKoHN+KfQu8ZkL2ZzfHed8vP7uDHHvwoP0II/og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 335B61F000D0;
	Fri,  1 Jan 2027 07:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798788025;
	bh=s13mP+zjZdF6Ugw1esXyClxsLpr9pD7rmZSqrhRscoQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y2GbYzqEEq/gKPd77aEm2Xh+JinfmzNz7SXhYF4tEEnRd8tndKuTEvSgNPkvDA6m8
	 qpyXbVNYAikQSQMKmUOnH0f1nKPsehJb989ow6Bj2h7hV3F3qAjYs26fB1lZh4IFE8
	 fgzHOkbfdV00pLoPYhmgKRTVcFK/ZwwLabrFVWOrPzgzgAmPEVnkYtVBM3PXT40ePE
	 5cp5TJxI1aZBLO5pl9SDHl9L3/KqWzJzHw3yVvg/vN5/blA+6l49b5149eil3qKvcl
	 LphzsAxT2tdpTDMRZyRa95NBY7snUsfbbhysxjJC/btGx4JIUK/LQ5jZtnE4b8raba
	 dBjuP0WsYWqQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B24B75501B;
	Fri,  1 Jan 2027 07:20:24 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Fri, 01 Jan 2027 18:20:20 +1100
Subject: [PATCH 2/2] ASoC: mediatek: mt8196: Turn off the AFE in system
 sleep
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-upstream-mt8196-afe-v1-2-77616eb9d3d5@retsim.com>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
In-Reply-To: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Darren Ye <darren.ye@mediatek.com>, Cyril Chao <Cyril.Chao@mediatek.com>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 Lewis Lakerink <lewis@retsim.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798788023; l=1503;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=5ML8w6mzsCLxxmWcAhxaFBvXptfWi2v9tiXzWr6W8tE=;
 b=frLy+g+T9JKnD0TLNRePh9reNDvdB2kEUHnjNeDQmxnSifCK/TKrDI/95aY3ziWT455LRA0+r
 +SfOzBaREZ+Bi3+6/K68xMYhX9Z34TaB81uF9kReZZ/+KhbD8EZqRdj
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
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
Reply-To: lewis@retsim.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lewis Lakerink <lewis@retsim.com>

An open stream holds a runtime PM reference on the AFE, and the PM core
skips the AFE in system sleep because it's a syscore device. So if a
stream is open when the system suspends, the AFE stays on and keeps
requesting the 26 MHz clock. The SoC then can't turn that clock off in
s2idle.

Use mtk_afe_suspend() and mtk_afe_resume(), like mt8173 and mt2701 do.
On MT8196 they leave the AFE's power domain on, which matters because
some of the registers that hold a stream's settings are volatile, like
AFE_DL_24CH_CON0. Turning the domain off loses those settings, and
nothing restores them after the sleep.

Fixes: 57513aabfe5b ("ASoC: mediatek: mt8196: add platform driver")
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
index 1194f0557e..e29aa46f2d 100644
--- a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
+++ b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
@@ -2283,6 +2283,8 @@ static void mt8196_afe_pcm_free(struct snd_soc_component *component, struct snd_
 static const struct snd_soc_component_driver mt8196_afe_component = {
 	.name = AFE_PCM_NAME,
 	.probe = mt8196_afe_component_probe,
+	.suspend = mtk_afe_suspend,
+	.resume = mtk_afe_resume,
 	.pcm_new = mtk_afe_pcm_new,
 	.pcm_free = mt8196_afe_pcm_free,
 	.open = mt8196_afe_pcm_open,

-- 
2.53.0.697.g625c4fb2daa



