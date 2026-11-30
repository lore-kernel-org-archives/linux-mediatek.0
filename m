Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BB6606A32E
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 10:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0ThMUIKc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoK4vf9z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yQHF9aSO2cWqbL9eNbYMYfUgD3U4PxjnuCQ5lkXwbmA=; b=0ThMUIKckFVs2TFquKGxacCyet
	JWNxN2vr4nxF3bKj6Lvd1gSuAYXKCKZp/LT5oVv9JfVK/cU3b1rofj/m3cA2HJxEaOTOMWbvKehFg
	TaSSGgK0tpC5DHBnXVi5sFf+1QQ+0NEDpFj7rcSjELovQewPkl1eFW3zlYvJO6a88tzNeF1Xi3TKD
	V1FRPuq14l4n5n7/Zrk4nQiPi0ucFOp03Uyw+H32njZ2TjjQOO9bIF1DeQ11shLEPsLxejDvromeG
	smVSWF2p+Y/X+wUJtzgeyVtAqPwDxryugM7sLvJTle+cymSJWWbFWg7PimtiDKgcKLqZrkC0JWJje
	1yrtmjnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyi6-000000049rS-2bI7;
	Mon, 30 Nov 2026 10:34:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyi6-000000049rK-0CG5
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 10:34:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A0AE41745;
	Mon, 30 Nov 2026 10:34:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796034853;
	b=hEmEDpdv9+Mcl5MIQFi4XVLTL+gagd5Bg1SA2ZyWLUBoFnY0ClB9AogqR4UggAO38EJE
	 brKEiB2R/qi/nxU9FBGqbLjI1eYqUfbdoMBeeIJbnBAUN+OddmXQFq+3j8owW0SAIu2md
	 ABsjlHI+9jiEiYKLhvEkgnSIMDOIqpglsgm65wd51ETywXC1v8lOy898535kDXYYM+NX1
	 C9TV94qognh4hzwcS3bcyzCaXZHam772PlCFA8pSDS31yq8r6RJOEOYVh4CCALRdaPZ+T
	 +CWRW7439I101Ays26OzU9mctmD03mmYcyhwHayufZ2etg1taRJ7nxHa3ErTT4viyNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796034853;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yQHF9aSO2cWqbL9eNbYMYfUgD3U4PxjnuCQ5lkXwbmA=;
	b=fU/ro11fKcU34KXRaFBL4L47rqu7JgntTssGpBab2ihlZGybjOJkMmiwy7G4bWUiC73G
	 Roydn4OZwljFYtmJlksYgnde8+ahCxSvNXAIAHRcJJAqwp5zgFFVrrDz8n0o5u5iIg4Mp
	 Ofh2mhdezebesNCot3GvGmk7Vq3B9XwuBLha7W1+1gQwUsDWwI4haTvx32DS1lAL4EJt9
	 tq7oR6tN9pLXD/AWoiynXHKiZTB3dtv8uvtVNL1225FU/L3pQTX7LoK433JnQmZ8xHKl9
	 Vl6hTxV56Va3yM6lgXLn5qaLThC0TT6Whpj4xzjAZRvJUZggrr9XgZ8ZcmUSYv0jJVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEB1A1F000C1;
	Mon, 30 Nov 2026 10:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034852;
	bh=yQHF9aSO2cWqbL9eNbYMYfUgD3U4PxjnuCQ5lkXwbmA=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=PoK4vf9zr8OuVS2OOFFpvQt3wnni8C0q91jWkvk0mlpsPHkMtOLDRQN/Lk1zZMVm9
	 kelDiOXU45+f1EHGsFm3UGXV5piKUmFK2s3hoV+70QWVj6xa9iKvpdNhyU76eY3UUI
	 30uA1CgeKD6dMzPIXw6TnlHXhg3uVxzHyE1KamRdNlw3sJ75AQ+/ao32habdT+jm6E
	 o+yivT3Az2oyoHpkwN6RHwVMSQ03UiujPq++ALY5PDCAcdFnu3MchcSAxKMOjek4oF
	 JUvsOKC+cwqO2wPGmXuDkeESvvxpoSfHdkyTCgmVDLeZYDZZ0I19c/+2MP0StKrNOe
	 cVu1PARll6Rpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C85E4E7B7;
	Mon, 30 Nov 2026 10:34:09 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, stanley.chu@mediatek.com, 
 martin.petersen@oracle.com, James.Bottomley@HansenPartnership.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 louisalexis.eyraud@collabora.com, linux-scsi@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] scsi: ufs: mediatek: pre-UniPro-1.8 adapt and clock
 scaling fixes
Date: Mon, 30 Nov 2026 10:34:06 +0000
Message-Id: <20261130103406.96018-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796034847; l=1927;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=ZkBAt5q5ex9IGJC+LxkH3lBMR0o2mFaQwwGuOFoeYFo=;
 b=89dF2EaSVkXfirfNh7t5QyLhmFOgcR0sUUcxdxPKDV6nh61KSnKDW+2bF3O5TgMHu78NImPpG
 2LX9MQxky0KDxIvJxlfr0PQzsNVS46+R74QbruYAY8fp2uc50PS6P1g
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
3. Round clki->max_freq and clki->min_freq with clk_round_rate() during
   ufs_mtk_init_clocks() so PLL-derived clocks whose rounded rate
   differs from the nominal DT frequency can scale back up in
   ufshcd_devfreq_target().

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

 drivers/ufs/host/ufs-mediatek.c | 58 +++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 13 deletions(-)

-- 
2.54.0 (Apple Git-157)




