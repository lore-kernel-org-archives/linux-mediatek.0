Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1690606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 12:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PkCpnZxf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcjICpc5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+2OXgjGxiHf6e08wnDuYEmFm+YW1o+EU/CaXYaOtVnc=; b=PkCpnZxf8us6I5LKC8RXm8Gmd1
	NH4fzXNNHewA2FZrIxV6xFS5WSULzImXbcW4Ngjf/H6tijpnk3RynnLDwgXpEZRn7ZmyGJh5Mekhe
	KK8++D4XKNpT3GOGJQCJzB2Yff2lybfYod6nz2BnZbhX8gHbsmOzEIXKZlGt275ggZZ0IZr1Zv3mQ
	O6I08g0qRm6XH1ptLsMtOIckTgZmzvbz6mAsDpgpx63qce7e7DFnIYUvMyMgfD1OLkZEMyKl1hpUF
	ABuoEWM4PCvnRlprFMK32+3uodTFu2dYZzlvfY5ygFVkVRoHTGOViXif1zUdbv7pO9ncmPMaqMrGe
	y3sTjALA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXXw-00000005Xon-29lx;
	Mon, 07 Dec 2026 12:10:20 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXXu-00000005Xnp-0gKx
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 12:10:19 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-3866a784546so4558900eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 04:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645417; x=1797250217; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2OXgjGxiHf6e08wnDuYEmFm+YW1o+EU/CaXYaOtVnc=;
        b=qcjICpc5XPWS9gudtKRYiCh8qwbdTh5SEtc5HthLu7Bbjxcg2EnEJ5YTDX54qzWD5p
         Tiawu3VtXfBum3KjXg45Sz/I4K9rPGGEESIcijYvbswi+wTM3aJyJVh5ThOxZmoCeY6J
         /Yqh5ADTQXiLsl+bGQEpeqduj8DF+WgRCtjJfCd+bJF4HZsLKKmQ60JatOTDxdz+n+0q
         mBLlB0ZVN0T+c5Mh6GiFntb4sAoFoQVFaJpzLai5WilkSLMOBo82TrK6Xcq2aD89nnt0
         jpnYW2QwQGh9oG4TiMkFv6ta9T1K1G9+HaiCYg+okE92H4FjXglAzp/xlyNen8BXIQLz
         u+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645417; x=1797250217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2OXgjGxiHf6e08wnDuYEmFm+YW1o+EU/CaXYaOtVnc=;
        b=CUr7ELdm0HUcp0FCgHoyygk1Q60mXOjqiW/MqqrNZVwbiOAbsXgcRBmDBu5+ezFiIe
         64gMNQK3RRv6s4XvbWMyC7BrzWVBLoa9EHDMMM7aZskVDG9nFqfKp0eVo3FNq3fLEc6N
         7eIlZnajXknz3s/FSgUtwltp/ztH2g+/xBXwLPjzUomf9ePzJdTj0d2QTZpVMWW+fYy+
         M9YMfq9OR0PMzmxzZxOlsSNnjNrDOiwKg4B3eyQ6LaIfeYhgG59ImHDXdyr1zmIgtIXw
         8fUm35yUWGinplWTgXs5kbU6Ltlb7Rm5/yI8QiAll7Z+4DXyjGjNsf9PkZGSPSOMn+XD
         0frQ==
X-Forwarded-Encrypted: i=1; AL+hErGK6Eptjt77VHz9qlEjEBGE87AK78OBLyC54Su7Pqz9GOANna7j6ZDKqkfp3ZvDA5hFjHg5jhHsatkTSUefcA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEaC5byqP2rDNbcB9+SWg57R2TRs054jv/vUAgJEU4PNtXBcriw
	mGj3Pvkf87GG0fNVq8lIzW6CrzM6aSOXxWZxW6d5JOpqpkbkrKGBCkDO
X-Gm-Gg: AZFdTZfgsWjab7s+QcIskQ9oTKiJb4FUZzjxeTUqJfEoSa8W6fjDpA5O/G7Slk2PRGO
	d5gGXt2AkF/um26HjP2wW9V7cio9I4hV6i9RHSz+2pOk25RXv288qgHkNVe4E5vp/jXHMz2DJHu
	Kl6tUZTdl9v1YDa5CBRz1s8hGy7Mv96mbbCjvElY4hOggi3W+VTMwQASe75Eegio7qW77MsK4Yo
	jF0Eqaky2ciJOmPjsj/lYjk+i6yR0p7uHi6Pp3Fm3kUR2/JYVGDSZCqZPb+wK1LhGiiMF/bYhjN
	6jVZu20k4wt63irBnsRJqSPGMZtK4WfoeioUYwgbH9b5Vrg4w2qImYTPaKvqK/VrpHXPex6ScD6
	pjCkNoTWi3cILXK7qjeeFpX8B/UEkL/uuZRhgoQFNsoH49Le/jgbNJ2GuZaPd/815aLPAQqLS0O
	1gkCdc4Y347DN7zEBZlJGf53j8cnlr1zmIXy+JD2sc6E0k+Y2hyWGxrSAGDx+kPVtwUJMIk5h52
	X5XdIBXKdZBfh8nl9FqMFuxHrYNPpDIU4orjUdoTVmMkadSJT3tCdvlsQYwBlLNDkAo7ctApsJ4
	FaAqY/QPYxY=
X-Received: by 2002:a05:7301:92d:b0:386:b827:de97 with SMTP id 5a478bee46e88-3875215c56cmr11200672eec.34.1796645416401;
        Mon, 07 Dec 2026 04:10:16 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:16 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 0/3] net: airoha: npu: keep NPU-shared DMA buffers in the NPU window
Date: Mon,  7 Dec 2026 22:09:52 +1000
Message-ID: <20261207120955.88611-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041018_199008_CB3F5BEE 
X-CRM114-Status: GOOD (  15.15  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB, as confirmed by Airoha [1].
On boards with 2 GiB of RAM nothing keeps the buffers the NPU reads
and writes inside that window:

- the mailbox buffers are streaming-mapped kzalloc() memory, which on
  arm64 bounces through swiotlb; on W1700K the swiotlb pool is at
  0xff6cf000, so the NPU version query reads back 0.0 and mt76 does not
  bind NPU offload (this is the issue behind the earlier "use coherent
  DMA for mailbox messages" / cacheline-buffer postings [2]);

- the coherent buffers mt76 allocates on the NPU device (NPU TX/RX
  rings, HW-RRO and TXD buffers) currently land in the window only
  because of early-boot allocation order; reserving low DRAM away makes
  the SoC hang right after mt7996 firmware load.

Patch 1 adds an optional "dma" shared-dma-pool region to the NPU
binding. Patch 2 attaches it as the NPU device coherent pool, so every
coherent allocation on the NPU device comes from the window. Patch 3
moves the mailbox to per-core coherent buffers, which then come from
that pool.

Streaming mappings are deliberately left alone. Packet buffers are only
passed through to the WiFi DMA engine; restricting them with a
restricted-dma-pool or a bus DMA limit forces swiotlb bouncing and cost
~22% of host-path WiFi TX in testing, and the default swiotlb pool is
itself outside the window on these boards.

Testing: the driver changes of this version were tested, backported to
OpenWrt kernel 6.18.60, on a Gemtek W1700K (EN7581 + MT7996, 2 GiB)
with a 16 MiB pool: the pool is assigned at 0xbf000000-0xbfffffff, the
NPU version query is correct, all three bands come up and PPE flows
are bound under offloaded WiFi traffic, with no warnings. Daniel tested
the RFC version on the same board with 6.18.57, including MLO. With
the RFC version on 6.18.55 and 7.3-rc6 all mt76 NPU rings/RRO/TXD
buffers come from the pool (~10.7 MiB used), host-path and offloaded
WiFi throughput are unchanged versus no pool, and boot still succeeds
with low DRAM reserved away. On net-next the series was build-tested
with W=1 (airoha and mt76 incl. MT7996_NPU, at each patch), checkpatch
--strict and dt_binding_check.

mainline en7581.dtsi does not have an NPU node yet, so there is no DTS
change here; boards using the WLAN offload need a 16 MiB pool, others
only need the mailbox (1 MiB is plenty).

Tools: patch 1 was originally written with Codex and patch 3 with
Cursor; patch 2 was written with Claude (Anthropic), which was also
used to rebase patches 1 and 3 onto net-next, rewrite their commit
messages and prepare the changes since the RFC.

Changes since RFC [3]:
- dt-bindings: allow the dma region without the optional ba region in
  the WLAN layout (Sashiko review)
- npu: move the dma pool setup into airoha_npu_reserve_mem_region()
  together with the firmware region lookup (Lorenzo)
- npu: airoha_npu_send_msg() no longer copies the reply back; the only
  SET caller that reads it, airoha_npu_ppe_stats_setup(), asks for it
  explicitly (Lorenzo)

[1] https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
[2] https://lore.kernel.org/r/20260809152813.585797-1-pawlik.dan@gmail.com
[3] https://lore.kernel.org/r/20261024154150.45733-1-gilroyscott1970@gmail.com

Chris Scott (1):
  net: airoha: npu: attach a coherent pool in the NPU window

Daniel Pawlik (2):
  dt-bindings: net: airoha: npu: add DMA pool memory region
  net: airoha: npu: use coherent memory for mailbox messages

 .../bindings/net/airoha,en7581-npu.yaml       | 41 +++++---
 drivers/net/ethernet/airoha/airoha_npu.c      | 97 +++++++++++++++----
 include/linux/soc/airoha/airoha_offload.h     |  3 +
 3 files changed, 107 insertions(+), 34 deletions(-)


base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.53.0


