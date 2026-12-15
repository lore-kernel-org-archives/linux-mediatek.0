Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B581606A692
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u/kW9tOI;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=c2iOGfHg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5tS/0M81he9LBfkHKTbuM2xGyFaKvZWfijSM5HpB8HQ=; b=u/kW9tOIcmygqC3yEUkZ5SRgPw
	8a03fJJjlwYMV5dCUY/hiK+Vele6wOTwbezTvK+a6SS+5GjsGkeF6rb+RiYU/eGpb7JVwFtlASIET
	YuLKTMnHVPJvhNie+px2CepV7veozT/HeMhZ9Ty1fvk0/1GrQXv3dlli9dQZ+XPDdM2MQefFuhN4A
	YdjxV4sUTmK3qO4UcB9tC5QxrLJtjBHrh0OPIBU9XlOs2S1gckCwXVw9z3PLG0ywFjdKY41x2SkwK
	C45bgMD8dScPfzXQX7sitgy11pBX3yrwUO7Mc30g5xtZEU10OxibS65h8bo8jigLAwjYRDBvcsXTI
	jxCteQZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTy6-0000000AudH-39xo;
	Tue, 15 Dec 2026 14:57:30 +0000
Received: from [216.200.240.184] (helo=mailgw01.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTy4-0000000AubL-1BUt;
	Tue, 15 Dec 2026 14:57:29 +0000
X-UUID: d541755ef89711f1a36277631523a8d6-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=5tS/0M81he9LBfkHKTbuM2xGyFaKvZWfijSM5HpB8HQ=;
	b=c2iOGfHgLGDhicDH6zipQWZBYYjkVDIIGsN7lcP5uzLH+SAOKxmsoUnBriCv6c42QlCNyHTcdz4x4yTmSIPrU2gQVPkh5Jr8qmTP81ToZn31ABSJtKKx3YLq1YtTF4r6akl/Xyixahq2Oq1OxTIA3ZN0Y/E8GjbOe5P2QYjyO9A=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:44d699b3-d6b7-4772-ae92-517dd419692e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:759dd665-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:102|136|160|836|865|888|898,TC:-5,Content:0|15
	|50|99,EDM:-3|-100,IP:nil,URL:99|1,File:130|132|133,RT:0,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d541755ef89711f1a36277631523a8d6-20261215
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1407521511; Tue, 15 Dec 2026 07:57:22 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:20 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:20 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 00/22] wifi: mt76: mt7925: add MLO hybrid and EMLSR support
Date: Tue, 15 Dec 2026 22:56:49 +0800
Message-ID: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065728_334260_542EAB55 
X-CRM114-Status: GOOD (  16.27  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds station-mode multi-link operation to the mt7925 driver:
three-link hybrid MLO (one link per band) and EMLSR for APs on a vendor
OUI allowlist. Hybrid MLO and EMLSR are gated by the chip capabilities
the firmware reports.

Patches 1-7 fix the basic rate sent in the STA phy TLV, with a Fixes
tag, then prepare the series with no functional change: named constants
for chip_cap, the DBDC band and the HT secondary channel offset, a link
STA wcid unwind helper, and a gated mt792x_mcu_set_dev_active() also
used by mt7921.

Patch 8 deactivates the DEV and BSS on disconnect and reactivates the
DEV before a reconnect, scan, WoWLAN net-detect or off-channel
operation. This covers the MLO to legacy switch fixed by commit
8f9e5807671e ("wifi: mt76: mt7925: restore the legacy BSS after MLO
teardown") and replaces its BSS re-add.

Patches 9-17 add the firmware interfaces the link setup needs (the
third-link band limit, the EMLSR OUI allowlist and a multi-link
remain-on-channel) and keep the MLD consistent as links are added.
Patch 12 keeps the pending link parameter of commit dd3f17ef69ed
("wifi: mt76: mt7925: keep MLD membership consistent during link add"),
and patch 17 removes it once all links are published before any
STA_REC.

Patches 18-22 send only the SEC TLV when the first key is set, apply
the link state the firmware reports, bring up all links at
authorization with one MLO ROC and install the existing keys on them,
remap hybrid MLO TX to the primary link OMAC, and add a hm_alg_ctrl
debugfs file to override the firmware link plan. As the links now stay
until the station is removed, patch 20 also reworks parts of commits
c3ce743bf8ab, 03f88ac6ea48, 870e1e1b10c6 and 361e79eeecd2; see its
commit message.

Support for an ML reconfiguration or an advertised TID-to-link mapping
of the AP MLD is left to a later series. Until then, a link removed by
the AP stays set up until the station is removed.

The series is based on mt76 commit 0519add28b3a ("wifi: mt76: mt7921:
add pci restore for hibernate").

v1: https://lore.kernel.org/linux-wireless/20261110031244.369014-1-emery.hsin@mediatek.com/

Changes in v2 (v1 patch numbers in brackets):
- Rebase onto 0519add28b3a, and use the shared mt792x_chandef_to_cw()
  in patch 11.
- Drop the sub-link memory leak fix [2], already fixed by commit
  d0c6b6533647 ("wifi: mt76: mt7925: free the vif links when all links
  go").
- Squash [9]+[10] into patch 8, [20]+[21] into patch 18,
  [22]+[23]+[24] into patch 20 and [26]+[27] into patch 21, so that
  every patch builds and works on its own.
- Patch 12 [14] keeps the pending link parameter until patch 17 [19],
  so every patch sends a complete MLD record.
- Patch 16 [18] raises the added links to the associated state itself,
  and its commit message is fixed.
- Patch 1: a NAN vif takes its basic rates from the NAN PHY setting
  instead of dereferencing a missing channel, and the Fixes tag names
  479146078a21.
- Patch 8: mt7927 keeps its fixed band, and the WoWLAN net-detect scan
  reactivates the DEV as well.
- Patch 11: a remain-on-channel takeover reports the end to mac80211
  only for a remain-on-channel that mac80211 requested.
- Patch 12: the links are no longer sorted by BSS index, so the
  secondary link can no longer be the primary link itself.
- Patch 13: a new link takes the lowest firmware link index that no
  remaining link uses.
- Patch 20:
  - Fix a double free of the WTBL index on the error path of the
    primary re-add.
  - Skip the BIGTK (keyidx > 5) in the key re-install.
  - Skip the link setup for a TDLS peer, and its keys in the re-install.
  - Set up the links only on the first authorization.
  - Keep a link that the AP removed while inactive set up until the
    station is removed, and tear it down then.
  - Drop .can_activate_links(), and send STA_REC_MLD_OFF with the
    STA_REC removal of every link again.

Emery Hsin (22):
  wifi: mt76: mt7925: fix the basic rate sent in the STA phy TLV
  wifi: mt76: mt792x: turn chip_cap bits into an enum of bit positions
  wifi: mt76: mt792x: use named constants for the DBDC band
  wifi: mt76: use named constants for the HT secondary channel offset
  wifi: mt76: mt7925: factor out mt7925_mac_link_sta_free_wcid()
  wifi: mt76: mt792x: add a gated mt792x_mcu_set_dev_active() helper
  wifi: mt76: mt792x: route DEV (de)activation through
    mt792x_mcu_set_dev_active()
  wifi: mt76: mt7925: deactivate the DEV on disconnect, reactivate on
    demand
  wifi: mt76: mt7925: parse the FW hybrid-MLO third-link band limit
  wifi: mt76: mt7925: gate EMLSR by AP vendor OUI allowlist
  wifi: mt76: mt7925: support multi-link hybrid/EMLSR remain-on-channel
  wifi: mt76: mt7925: describe the whole MLD in the STA/BSS MLD TLVs
  wifi: mt76: mt7925: assign a per-MLD firmware link index
  wifi: mt76: mt7925: share the primary OMAC across MLO links
  wifi: mt76: mt7925: carry the STA decap offload to later links
  wifi: mt76: mt7925: split link sta add into alloc and commit phases
  wifi: mt76: mt7925: publish every link before sending any STA_REC
  wifi: mt76: mt7925: send only the SEC TLV when the first key is set
  wifi: mt76: mt7925: apply FW-reported MLO link state
  wifi: mt76: mt7925: bring up all MLO links on authorization
  wifi: mt76: mt7925: remap hybrid-MLO TX to the primary link OMAC
  wifi: mt76: mt7925: add hm_alg_ctrl debugfs to override the MLO link
    plan

 .../wireless/mediatek/mt76/mt76_connac_mcu.c  |    4 +-
 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |    2 +
 .../net/wireless/mediatek/mt76/mt7921/mac.c   |    7 +-
 .../net/wireless/mediatek/mt76/mt7921/main.c  |    9 +-
 .../net/wireless/mediatek/mt76/mt7921/mcu.c   |   10 +-
 .../net/wireless/mediatek/mt76/mt7921/pci.c   |    2 +-
 .../net/wireless/mediatek/mt76/mt7921/regd.c  |    4 +-
 .../net/wireless/mediatek/mt76/mt7921/regd.h  |    2 +-
 .../wireless/mediatek/mt76/mt7925/debugfs.c   |   39 +
 .../net/wireless/mediatek/mt76/mt7925/mac.c   |   25 +-
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 1093 +++++++++++------
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  644 +++++++---
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |   25 +-
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |   58 +-
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |    4 +-
 .../net/wireless/mediatek/mt76/mt7925/regd.c  |    4 +-
 .../net/wireless/mediatek/mt76/mt7925/regd.h  |    2 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h   |   61 +-
 .../net/wireless/mediatek/mt76/mt792x_core.c  |   23 +-
 19 files changed, 1467 insertions(+), 551 deletions(-)

-- 
2.45.2


