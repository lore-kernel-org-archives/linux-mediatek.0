Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D869F606A322
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 06:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X0DGyxBo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+SQQP9V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rBkVaKgv5tKKwKlIuv3negLvXjgLMql2ghRw+tNbRBM=; b=X0DGyxBoeOlMds8HVmXkHxxAAj
	1+V4E0VJz8pLvkWgOvuoOkLSNx26Yq6zw0Y2DXZy8gixIYIeTbjTGU2jsU9Uk09JkMP3H5fRiRwvs
	x+xothszJkFzO2OnSpBpPaRm144c3TLmwHVIGw2jWh0d1jRUfMqxtwB6Nt8W/7x6Jntx5KBda7VZ3
	IAhlugYvklYeGW/b0hmtAuCJYJvdhs60IHCYyIPWtBf7s3EgSvVQBVItlqjcgWG7sKYEI3a+MWVQJ
	RPeLZaW9+kzxe6tXFwfN+pdR/reY9T0i1MZJqQD2Z14ggZ+tdx44dcZeAKEcMJUgj7gl6/viNkjtV
	Z0NJKiig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRrG-00000004gcj-2JtA;
	Mon, 07 Dec 2026 06:05:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRr2-00000004gaL-2vJU
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 06:05:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 28CA961CF1;
	Mon,  7 Dec 2026 06:05:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796623539;
	b=xDnwcz2gF1Uj+5yVyNqz4nIj1hFj7xi/KlX+YmTlvPzhLz0yWrWWh35BPziLo4cqUzkB
	 1UChH44pOa1tbvSJKqsmXQ/e7iHhYq6o7OACSucH/Xi/T1jItLyPMvUoFbO/QxwnP5oGg
	 o1jH3T84kv11CI5QPHzdOrrLLOz16tgr8GGHV7OP/joe/EH5KvFTyAMlYzUciLffqiWuV
	 UkrmUjlGjpbMQy7nwTG8KVwpVYhSFNcL06YVRJLQwT+Qph1o+3+JxZMq2FKtHm+RrDI44
	 aO4cIzC4WG3Sey6+zZU3dMqebMx9yobJT1t1ceoN6r1wMDT1vbdSrneJWcVEo4LA+Dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796623539;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rBkVaKgv5tKKwKlIuv3negLvXjgLMql2ghRw+tNbRBM=;
	b=Zs+YSg11eyHFchz73bAnWc7DWLKVeVPgn329f6h97NoDxUIkNCWR+aTdE+OhMrQJC3ii
	 y9vzAuaIZ/jtJNQXmUIEfDjVvgRc0OFYM0MktIX6pabC+72xkn3pHqDvU3ZbEU8SDjBCP
	 S07a8alUpbIscg2AN4LSlSdaSBWIi6ntGay1fBN/gupvY/aENuJ3I712Db713sDJH28Zg
	 Jd8c9rawkGCbyTCIL6lrc1vEaPwuMqvB2hJOhHXxhaDLw/wedGpwm//fb6CoXR/OJdCfL
	 W3+3vjgmFrGNOE1eEkITSPYz0abKkYuJrvRCBYM6YTtOaqI8Hw0Meu7KyrKoBlikbVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5657C1F00936;
	Mon,  7 Dec 2026 06:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623539;
	bh=rBkVaKgv5tKKwKlIuv3negLvXjgLMql2ghRw+tNbRBM=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=n+SQQP9Vlco/wSSRi78pyNzJSq+nf9egoZ4G1MAN4qtWjvt9xPyai6Fp0GFRLM0h/
	 zSdDKFr507YJORw1D8KSQgfvo7b4o8JanbK6outLE155A42aoxNnvYq9TCwps+fZb9
	 Dwb5KdTV/nQptPlCgdRcMPxmJ5EkdlNz5yl4CQ9e731RUuLUGIw/NVD/z/cPiSWnFi
	 MSZYlrz6ULtVO+JKNbDeg1fp6SeaoG46CxoCTz0rrJz+nPy0Tx7Z9YClVRvTg+Fl8S
	 ibI/0Nknd4OkjjgWGoHZZLFe3KU2cenxlJISDWQcWtyPQutb72AFIHNiOGgOi4x/q8
	 avmpJ7BnGFyKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1FF150B0C;
	Mon,  7 Dec 2026 06:05:38 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, martin.petersen@oracle.com, 
 James.Bottomley@HansenPartnership.com
Cc: chu.stanley@gmail.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, louisalexis.eyraud@collabora.com, 
 linux-scsi@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/3] scsi: ufs: mediatek: pre-UniPro-1.8 adapt and clock
 scaling fixes
Date: Mon, 07 Dec 2026 06:05:37 +0000
Message-Id: <20261207060537.91526-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796623537; l=2542;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=zT5sU/fFh+qf9m/5xoDV8srwplEtrm8YalCZzcc0giY=;
 b=mNx0F5Uvdk03BDcDRUUQaCNjfkXJacfpIo3N0HeDmG2SIQszMcMkcRimZV6tZswPsrb7s8SlA
 8bnim17PTHOCO6KPr3WsOceZYfufdvmk+eV+T7HlG67rNs0Mvpg5w7U
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three bugs in the MediaTek UFS host driver:

1. Skip ufshcd_dme_configure_adapt() when host->hw_ver.major < 3 so
   pre-UniPro-1.8 hosts do not fail DME-SET on PA_TXHSADAPTTYPE (0x15d4)
   on every power-mode change.
2. Allow _ufs_mtk_clk_scale() to switch ufs_sel when the optional
   ufs_fde clock is absent, matching ufs_mtk_is_clk_scale_ready() and
   removing the need for dummy identical ufs_fde_min_src/ufs_fde_max_src
   DT entries.
3. Round clki->max_freq and clki->min_freq to a clk_round_rate() fixed
   point during ufs_mtk_init_clocks() (when not using PM OPP tables) so
   PLL-derived clocks whose rounded rate differs from the nominal DT
   frequency can scale back up in ufshcd_devfreq_target().

Changes since v3:
- Patch 1: rebased onto linux-next (no code changes).
- Patch 2: carried Reviewed-by from Peter Wang; rebased onto linux-next
  (no code changes).
- Patch 3: addressed Martin K. Petersen's review: skip rounding when
  hba->use_pm_opp is set, iterate clk_round_rate() to a fixed point so
  ufshcd_devfreq_target() re-rounding matches clki->max_freq, and
  snapshot the original bounds before updating clki->curr_freq once so
  max_rounded == orig_min cannot clobber it with min_rounded; dropped
  Peter Wang's Reviewed-by due to code changes.

Changes since v2:
- Patch 1: carried Reviewed-by from Peter Wang.
- Patch 2: rewrote the commit message per Peter Wang's review (dropped
  the MT6789 DT example and explained that making ufs_fde optional lets
  platforms omit dummy identical ufs_fde_min_src/ufs_fde_max_src DT
  entries).
- Patch 3: carried Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Patch 1: corrected Fixes tag to 7212d624f863 and clarified mainline
  behavior after d3eba21c7170 vs older stable kernels.
- Patch 3: use IS_ERR_OR_NULL(clki->clk) and cast max_rounded to u64
  before comparing with U32_MAX to avoid 32-bit -Wtype-limits warnings.
- Moved AI assistant disclosure out of commit logs (below --- and in
  this cover letter).

Found on hardware and drafted with an AI coding assistant.

Ilia Snezhkov (3):
  scsi: ufs: mediatek: skip PA_TXHSADAPTTYPE on pre-UniPro-1.8 hosts
  scsi: ufs: mediatek: allow clock scaling when ufs_fde is absent
  scsi: ufs: mediatek: round scalable clock bounds to clk_round_rate()

 drivers/ufs/host/ufs-mediatek.c | 81 +++++++++++++++++++++++++++------
 1 file changed, 68 insertions(+), 13 deletions(-)

-- 
2.54.0 (Apple Git-157)




