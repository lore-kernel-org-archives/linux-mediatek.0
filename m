Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B52606A32E
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 05:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aidSGUeG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iVT17lCm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:
	From:Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6QhHzLS/HrYYQsmrOBtlk2x5MY9VElIImgCc7HSRywg=; b=aidSGUeGtcx8BfIDc540k4yxFR
	GLIgHs9z7asMIr00nI9cCQVkGgUNbyZimwRYW9orLPSpMd7viTOZjsB+yr8NJjKDBVzE8ZgN7ohFw
	WzjmWUwpSC5GaeM/bKth5VOTYD6dMnt2fSNw7AgFXbfJPdl5mgL7v7Zq11/y1A2m7cze9C4Bdc15q
	PMvL5ybVYGv+VMESGTrm2hiIQV/fiYQ6xejlitKFPo5Z/ZcrS2AIbbDiJMlA6CVeFhp9XKLkHV/t7
	cXDuZbawS12BUJlbYtR5KpMu1Jr2YTydZ28OAxEW/jHzVRAA8lEpYFC8GjaGoT87SDnYuYT2l3xau
	Xh0opsgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX1T-0000000Dv0W-0IJJ;
	Thu, 10 Dec 2026 05:48:55 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX1R-0000000Duzm-0WnM
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 05:48:54 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4eb0b989f0eso1063898b6e.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 21:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796881731; x=1797486531; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QhHzLS/HrYYQsmrOBtlk2x5MY9VElIImgCc7HSRywg=;
        b=iVT17lCmnQAk1oQ3er9RVbNbghZnBdh9oowixYmQaLCaAP5orwHXF2GRUvgH7dc0gr
         K8PJKvwa9xSar1iie6/m92LqomkItxdB3yWlo5WvLoTZAH2gvXq1zjNL5L6IoyPOoIgB
         GEePn+Y6BM5hvy1MCYYtbCp92F/OZ+xXQTHWL3nnVtpt63ERQl1qaX/IBBHj8ST5IcNu
         7t4oz586Im8CA3KoEtf6fz1ry9CTTl1eWfG8Y3bzPER+kWNiyDMMHbNFZyvXwWLZ6zeE
         hMs4iDoIgRQnCMyXrk5bFlQthIiNzp+uNZuktL1hZVrfNfRzWw+g3HuoaSDcAucG88Xf
         wBaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881731; x=1797486531;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QhHzLS/HrYYQsmrOBtlk2x5MY9VElIImgCc7HSRywg=;
        b=zUQ8HaknPwCoPduV0iq6/2AmioQ3wsv3XlRjkVJCBxnJHM7lB1/nIt1hczBHceSOET
         SrFOyM9E3L1suHWvvgm9Y53u2/DUhQgpjolcW86mmFHyzguXBeNTtxh6qqdaI46Wlc0c
         MGqZDMA98I0wu+PGrH5t+VCaQsYtKYAB9TMEQwriJnjc3jfUTFXer8e1w8NK/4OTmaS1
         xxo5dSwxXXzsRhCL6ASsNcaj/8h/VHQ6O3ZEvQOve9oaEs03CiP/QcqCI1xUYqscyTUN
         0/xqNvsUDFALENHEdHzfp0mp0ROpwzmHjAIrhK1PEYxJrlkwYn9ArgxAOQo4n0zzPv4W
         AN7A==
X-Forwarded-Encrypted: i=1; AL+hErHO5ub/MSqexcCEljiMI8LTfGiBbeb9pVb7XnvA36vKX/EPNJjiCmDYtdwN8I2qRWuWHxLfJmOAFGSYDkMqcw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/i4+a8vEBmzf9zsaWDWr2uu1YNnxtHx9QGFuXaGyomjgG4VGNh
	rF/csv97+SvE7wLRME/yl3uVJIcLsBoZD+FbsI8MiWaop30EyLtMUFU4B2z+EWONlWpTVuoL1Gu
	7ix5l8i17nA==
X-Received: from jabko1.prod.google.com ([2002:a05:6638:8f01:b0:622:9529:ee52])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2387:b0:4d6:9133:cfed
 with SMTP id 5614622812f47-57fab15b082mr1315532b6e.50.1796881730918; Wed, 09
 Dec 2026 21:48:50 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:43 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-1-yidilin@google.com>
Subject: [PATCH v2 0/2] drm/mediatek: dp: Fix AUX reply handling
From: Yidi Lin <yidilin@google.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_214853_205571_FC08CAD8 
X-CRM114-Status: GOOD (  12.08  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: Simona Vetter <simona@ffwll.ch>, Yidi Lin <yidilin@google.com>, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, Matthias Brugger <matthias.bgg@gmail.com>, linux-mediatek@lists.infradead.org, CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes how mtk_dp waits for AUX replies.

Patch 1 fixes I2C-over-AUX NACK (and I2C_DEFER) replies being reported
as timeouts. The controller raises a different receive-complete status
depending on the reply code, and the driver only waited for one of
them.

Patch 2 is v2 of "drm/mediatek: dp: Wait for the complete AUX reply
before reading it" [1]. v1 waited for receive-complete or the 400 us
timeout status, and treated the timeout as a failure. That broke AUX
reads with a CSOT MNB601LS1-6 eDP panel on MT8189. The panel starts its
reply ~275 us after the request, within the 300 us the DP spec allows,
but a 16-byte reply ends ~440 us after the request. The controller's
timeout counter runs from the end of the request to the end of the
reply (confirmed by MediaTek), so with the default threshold (~425 us)
it expired while the reply was still being received. v2 only treats the
timeout as a failure if no reply has started.

Tested on ChromeOS kernels (v6.6; v6.1 for MT8188) with the series
applied:
- MT8189 eDP: CSOT MNB601LS1-6, CMN 0x1162, BOE 0x0e08, BOE 0x0b34
- MT8196 eDP: AUO 0xfeb9 (defers 16-byte EDID reads)
- MT8188 external DP: 4K monitor with DDC/CI, displayed at 3840x2160@60
- MT8195 eDP and external DP: AUX transfers only (EDID, DPCD, I2C,
  DDC/CI); the display was not enabled in that setup

EDID and DPCD reads returned the same data as before on all of them, and
there were no AUX errors. Before -> after:

| | EDID via the DDC adapter | I2C NACK |
| --- | --- | --- |
| MT8189, BOE 0x0b34 | 256 B: 266 -> 6.5 ms | -ETIMEDOUT (10-20 ms) -> -EREMOTEIO (~0.5 ms) |
| MT8189, CSOT MNB601LS1-6 | 256 B: 275 -> 12 ms | -ETIMEDOUT -> -EREMOTEIO (~0.9 ms) |
| MT8196, AUO 0xfeb9 | 256 B: 547 -> 23 ms | -ETIMEDOUT -> -EREMOTEIO (~0.5 ms) |
| MT8188, external | 256 B: 268 -> 10.8 ms | -ETIMEDOUT (19 ms) -> -EREMOTEIO (0.8 ms) |
| MT8195, eDP | 128 B: 148 -> 3.1 ms | - |
| MT8195, external | 256 B: 276-547 -> 10.5 ms | -EIO -> -EREMOTEIO (0.8 ms) |

[1] https://lore.kernel.org/r/20261112061736.4014993-1-yidilin@google.com

An AI coding assistant helped with the analysis, the test tools and drafting
the commit messages. I reviewed and tested all of it and take
responsibility for the series.

Yidi Lin (2):
  drm/mediatek: dp: Handle I2C-over-AUX NACK replies
  drm/mediatek: dp: Wait for the complete AUX reply before reading it

 drivers/gpu/drm/mediatek/mtk_dp.c | 91 +++++++++++++++++++------------
 1 file changed, 56 insertions(+), 35 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


