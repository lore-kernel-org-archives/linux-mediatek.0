Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CE7606A683
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 07:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UTShsVhe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfhIZQnz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/VcsrKeFJnPgU1hjg3unYb2dYbp4nPSbqxtvxguro3U=; b=UTShsVheYhW3PD6NJjrAnBBXSS
	LzvxQXbavyK59/qtdrA/c6O7OT53Sllb78Zsj9FbBcdvleKfk1VWJLzhzT/MslieWRa3vdWFNkq2o
	x7XzDu2UavXX6sSifxMrgncSu59LODrEVEFCx1UOaQmfGZnqJVn69mJxTdK7oxrCCyCuIsjwXIVnY
	KsdIQkhjT8l0KjRwxyRpY0E5V0rb5W9brBNSbkoT2e4spi0KR2CAlo110kvKcE074VmMuaEChIeMM
	SLKf4dI80WkJJuNaFKxfPbCyaziVW1+9yx0lUDDa2eZoKOprplcOLeEtcSO3VD5FvyXBZu0a+ak0m
	2HVdLMDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjWw8-00000000wJn-2FGn;
	Fri, 01 Jan 2027 07:20:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjWw6-00000000wHR-2IBI;
	Fri, 01 Jan 2027 07:20:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 707FE60A58;
	Fri,  1 Jan 2027 07:20:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798788025;
	b=mB18byFhS9bcdFmAU5xvekZLDt344+sar1RJ0mR+ffFq86rO4oJFMedYMhkrEV7cVhBM
	 +CUDraTojX2Xi5VDk+UuJqI15BU+K0iWjVc4vGW9hGPIdcRdGF95aAXsmRXKzCK7a++Mh
	 SIIt+REkFgteUnLRc7y3WqAk86EkJiGzXWwVlWe6uu8ns1JEtZ3WeU9MtlZaaoPMI5sIn
	 wXwohEvtBy3vxSZRD9xcpbDHEF+j78AOWGwDw/JMmNadogT+9Ad6aP7D+0PKlWn2jzOLY
	 Kj/CD9kuRTZ1kYA3PW1KsXEJM2ZZJuUagplfDt/ooy5sMEmf2deOG3ncnvlPp1UWbCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798788025;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/VcsrKeFJnPgU1hjg3unYb2dYbp4nPSbqxtvxguro3U=;
	b=M5ANIsNhR+0mC2i14weC9o5u/dFOmKpiQ568uffNkOcV3WjcS8sOOU1801ZIGY4sbmH1
	 yJ34nb4WVFxoD1yowS8S0tEhpl/x5LRoHvmW+31EP57laPBRlIyAmzMlxEBzovmLccMpt
	 G/Ltl9TtMefDs3XQLJSMSdnr+OgFAh1p7/ufh+gx0Cw56e1CJoTKbNodl8Kdc0AsepifC
	 LFBF9SPAEDqTsy77njyHTBBWt6J68hQlTDc4oii9y81dXRIJxCixblfYmusOeHOzoKT8s
	 wC/Yyb1G9vVlCdffwuEpHU0hfgZ5jt3QM0RVrISGO6bbZUxBlvRV1qjE/T0UaMBf+3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 954A91F000CA;
	Fri,  1 Jan 2027 07:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798788025;
	bh=/VcsrKeFJnPgU1hjg3unYb2dYbp4nPSbqxtvxguro3U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EfhIZQnzX4pdeUlSDXB6LLOr+F2W4xdBpGh7PKc6u6+/zNeMc7xHUJF/WVzYY8NB+
	 TFWrR0IMiL8ZPBcNMGpL0rAzwZ0umAxIiCHaRcw79bOAzQO+1e9fIAgTUkeN4xfBGC
	 dPQtBVyKA+qGuig9yv3pqwZXD0IbnX7jWD9macBSoqZKY8GnrzdoMsE900/8kyOQqe
	 ZTf/ZzpssYEecYZRN/2RqXZHt5hTsUPry0e3Ep1EZ/XstbCLahGjNg3bEmbMPMVJ9q
	 pMYSgf+tQLiX7zn4LKKXWtfs9n9ZGDTLc7KmVDqJv1IRLOuAjB120ukqiasZlBANge
	 DUpgD3dL47N5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 252FA55017;
	Fri,  1 Jan 2027 07:20:24 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Subject: [PATCH 0/2] ASoC: mediatek: mt8196: Turn off the AFE in system
 sleep
Date: Fri, 01 Jan 2027 18:20:18 +1100
Message-Id: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDuQaKjVqxQXMZm0U/CHTBRBv
 LvRLr/FezsIRSaBttgh0srC05ihHwW4rx0/hOyzoVRlrbTSuMySItkBh/TSzRNtIAzG18YZV/n
 GQC7nSIG3+/ru/pal/5FL1wqO4wQ9/mlbdwAAAA==
X-Change-ID: 20270101-upstream-mt8196-afe-f4d74c4c3d94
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798788023; l=3512;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=fzJ9U0PbDMAcVgMlfDuAKPvY+PShd8r1z9cqA34myNs=;
 b=BAQc0h0dqAyAN/nge4h2CuWqXmLMy2hSWSP3rMoB7G89HbD9zRYUbAwos6llKNPZ8H4M4Fs7P
 EMNQvw+MyGTCi6C7tfETAnYM7bxE3MTiZGr0qz9W0za5UalPxIWu33a
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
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

Hi all,

On my Lenovo Chromebook Plus 14 (MT8196), the 26 MHz clock stays on for
the whole sleep if a stream is open. Patch 2 fixes that with
mtk_afe_suspend() and mtk_afe_resume(), like mt8173 and mt2701 do.
mtk_afe_resume() ignores a failed resume though, and when I forced one
on this laptop the kernel panicked, so patch 1 fixes that first.

This is how long the 26 MHz clock was off in a sleep with a stream open:

               before           after
  playback     0.0 of 28.9 s    59.7 of 59.7 s
  recording    0.0 of 29.4 s    59.4 of 59.4 s

Both streams carried on after waking, with and without the patches.

I also tried fixing it the way mt8188 was fixed in 6c97476ea8d6 ("ASoC:
mediatek: mt8188: Suspend the AFE across system sleep"), with the AFE no
longer a syscore device. That turned the clock off too, but it also
turned off the AFE's power domain, and playback stopped with an I/O
error after waking (recording was fine). That's probably because the
rate and channels for that stream are in AFE_DL_24CH_CON0. It's
volatile, so they're lost when the domain is turned off.

To test patch 1 I used a kprobe to make mt8196_afe_runtime_resume() fail
once, after a sleep with a stream open. Without the patch the kernel
panicked about 1.5 seconds after the stream was closed. With it, runtime
PM turned the AFE back on and playback carried on.

I also made the resume fail every time until the stream was gone.
Playback stopped with an I/O error, and there were still some clock
warnings from turning the APLL off, but the next stream worked.

There might still be a race in those helpers. If the AFE is on with no
stream open when the system suspends, runtime PM could suspend it a
second time before the card has resumed. I couldn't trigger that here
though, because the AFE turned off as soon as I closed a stream.

There's a pending series from Venkat Yadlapati that uses the same
helpers on mt8192 [1]. It already passes on the error from
mtk_afe_resume(), so patch 1 should be useful there too.

From reading the code, mt8189 probably has the same problem in system
sleep. I don't have one to test on, so I've left it alone.

There's no device tree for this laptop in mainline yet, so all of this
was on v7.4 with the cabochon/linux rauru-7.3 patches and some local
ones. At least one of the local ones, a clock fix, is needed for the 26
MHz clock to turn off in sleep at all. I built the sound tree's AFE
driver and common code as modules for that kernel. On the sound tree
itself I've only compile tested the series. I don't have an mt8173 or
mt2701 to test patch 1 on.

I used an AI coding assistant to find the bugs, write the patches and
the test scripts, and draft the commit messages and this cover letter
(see Documentation/process/generated-content.rst). I've reviewed it all
myself.

[1] https://patch.msgid.link/20261217-aries-audio-v3-3-d756b6ec56c3@yahoo.com

Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
Lewis Lakerink (2):
      ASoC: mediatek: common: Handle a failed resume in mtk_afe_resume()
      ASoC: mediatek: mt8196: Turn off the AFE in system sleep

 sound/soc/mediatek/common/mtk-afe-fe-dai.c | 13 +++++++++++--
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c |  2 ++
 2 files changed, 13 insertions(+), 2 deletions(-)
---
base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
change-id: 20270101-upstream-mt8196-afe-f4d74c4c3d94

Best regards,
--  
Lewis Lakerink <lewis@retsim.com>



