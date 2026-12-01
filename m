Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C54606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 10:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ExZM2VVN;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RBWjps48
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=w6q1Jj2L30qvF8MEi98ANxTAquXQ+zsfzxL/ZHhm9/A=; b=ExZM2VVNHZdG5rPErg/ritSd+3
	Trq1PbEv/07SSj4IaBwUCGMUM9hhjpUT4yd5YRjJ5hvOlDyHk9WdZfK9gjpqAYj/txPJ0IxYfeOns
	nmiznXNVeyNFJVc1D9l9OHu2k/3BadrneytG4N0wh3xk4TZL3uKUy5DYVcOfU+CdSt9AL9gcBW9mb
	BXF4mff68TotisRuf6dM2vNk8pJTCtSnu2DxWaTY0lnJyEw4aOz6IiooGJqv4kMRQuwcpz8E9952c
	dfEPRFGsNQfIFz07UmUmoiQSgOo6d349Ku0tr49Mi9KS/KVOZjuzJBsv/LPsOrZ4PH3J6jwKDiMfF
	EHK67OoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKoB-00000007JNm-3jWU;
	Tue, 01 Dec 2026 10:09:59 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKo9-00000007JM2-2JOo;
	Tue, 01 Dec 2026 10:09:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796119794;
	bh=XIqrpseK5OmsxGos+S9iDIoh52gGgOQN6DgcW+gPFqI=;
	h=From:To:Cc:Subject:Date:From;
	b=RBWjps48q2eTeThKqpj/nJQG6z2XcTWty2j8AbY6vahoaHNLG/gbRokjUBEL3FKt7
	 glmlV47OK02ryMdHjgNK5g/2gv7XHZBEHnsxv/tPkreVpOjeOvL8wyt47YxoKzVj0k
	 DZqzMox7RD8yFB/9CQOrdgxZARzSrJttyN+dcq3BSlA+ZL6sjWFGEfMC6GrtqPKf4c
	 LhJElJ8eJmkqbdvV9P8PZb8vVL+es+ICjAt34tojqXUf6aBllyOmNQeHMhsv0zdjMf
	 ZnhdiIP13yzjKOOxwzSnv9wSBMlQ16rm2LVJBNi4yIjUWWezdfcIpqqFWwLDqKzAWb
	 Uqvr31gCGoVfw==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A408A17E03C7;
	Tue, 01 Dec 2026 11:09:54 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: arm-soc <arm@kernel.org>,
	soc <soc@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	matthias.bgg@gmail.com
Subject: [GIT,PULL,1/2] MediaTek ARM64 Device Tree updates for v7.5
Date: Tue,  1 Dec 2026 11:09:45 +0100
Message-ID: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_020957_770349_91B095A4 
X-CRM114-Status: GOOD (  13.96  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-dts64-for-v7.5

for you to fetch changes up to c9b3683042200620c60d4b89c4a95628f676d9c4:

  arm64: dts: mediatek: Move watchdog disable external reset to chromebooks (2026-11-24 15:28:36 +0100)

----------------------------------------------------------------
MediaTek ARM64 DeviceTree updates

This mainly fixes a couple of issues in the currently supported
MediaTek SoC and device(s) devicetrees, and starts adding some
support for one new machine; in particular:

- MediaTek MT8173 SoC
  - New machine compatible for the MT8173 Amazon Fire HD 10 2017
  - Addition of keypad controller node in MT8173 (to be used in
    tablet form factor devices, such as the Suez Fire HD 2017)
  - Fixes for the DA9212 and MT6397 regulator nodes found on the
    MT8173 Google Elm Chromebook
- MT8186, MT8192, MT8195 SoCs
  - Regulators related fixes for MT8186 Google Corsola Voltorb,
    MT8192 Google Asurada, MT8195 Google Cherry
- MediaTek Genio boards
  - Type C port mode/connection, and on-board USB Hub related
    fixes for all of the MT8390 (and MT8395) Genio EVK boards
  - Fixes for the DSI panel power supplies on MT8390/95
  - Important fix for the MT8370 (variant of MT8390) SoC changing
    the CPU map for the last two cores, moved from being number
    6-7 to 4-5, fixing scheduling issues and computation of CPU
    capacity parameters
- General fixes
  - Moved watchdog external reset disablement to Chromebooks as
    only those are handling reset through EC, fixing issues with
    board reboot on Genio and other IoT, smartphone and tablet
    form factor boards

----------------------------------------------------------------
Chen-Yu Tsai (11):
      arm64: dts: mediatek: mt8173-elm: Fix DA9212 compatible, node names and labels
      arm64: dts: mediatek: mt8173-elm: Fix DA9212 regulator names
      arm64: dts: mediatek: mt8173-elm: Tighten MT6397 regulator voltage ranges
      arm64: dts: mediatek: mt8173-elm: Tighten DA9212 regulator voltage ranges
      arm64: dts: mediatek: mt8390-genio-common: Fix type C port mode and connection
      arm64: dts: mediatek: mt8390-genio-common: Split out USB hub enable pin mux
      arm64: dts: mediatek: mt8390-genio-common: Fix swapped USB hub labels
      arm64: dts: mediatek: mt8192-asurada: Add ramp-delay for MT6315 regulators
      arm64: dts: mediatek: mt8195-cherry: Fix ramp-delay for Vgpu
      arm64: dts: mediatek: mt8186-corsola-voltorb: Add MT6319 ramp-delay
      arm64: dts: mediatek: mt8192-asurada: Fix swapped regulator ramp delays

David Lechner (2):
      arm64: dts: mediatek: mt8390-genio-common: add the panel vddp-supply
      arm64: dts: mediatek: mt8395-genio-common: fix the panel supplies

Louis-Alexis Eyraud (1):
      arm64: dts: mediatek: mt8370: fix CPU map core ordering

Luca Leonardo Scorcia (1):
      arm64: dts: mediatek: mt8516: remove cpu3 armpll clock-name

Marc Zyngier (1):
      arm64: dts: mediatek: Add EL2 virtual timer interrupt

Nícolas F. R. A. Prado (1):
      arm64: dts: mediatek: Move watchdog disable external reset to chromebooks

Ryan Brue (2):
      dt-bindings: arm: mediatek: Add MT8173 Amazon suez
      arm64: dts: mediatek: mt8173: Add the keypad controller

StarField Xu (1):
      arm64: dts: mediatek: Fix malformed SRAM ranges property

 Documentation/devicetree/bindings/arm/mediatek.yaml      |  1 +
 arch/arm64/boot/dts/mediatek/mt6779.dtsi                 |  3 ++-
 arch/arm64/boot/dts/mediatek/mt7981b.dtsi                |  2 +-
 arch/arm64/boot/dts/mediatek/mt7986a.dtsi                |  2 +-
 arch/arm64/boot/dts/mediatek/mt7988a.dtsi                |  2 +-
 arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi             | 52 ++++++++++++++++++++++-----------------------
 arch/arm64/boot/dts/mediatek/mt8173.dtsi                 | 10 +++++++++
 arch/arm64/boot/dts/mediatek/mt8186-corsola-voltorb.dtsi |  1 +
 arch/arm64/boot/dts/mediatek/mt8186.dtsi                 |  3 ++-
 arch/arm64/boot/dts/mediatek/mt8188-geralt.dtsi          |  4 ++++
 arch/arm64/boot/dts/mediatek/mt8188.dtsi                 |  4 ++--
 arch/arm64/boot/dts/mediatek/mt8192-asurada.dtsi         |  3 +++
 arch/arm64/boot/dts/mediatek/mt8192.dtsi                 |  3 ++-
 arch/arm64/boot/dts/mediatek/mt8195-cherry.dtsi          |  6 +++++-
 arch/arm64/boot/dts/mediatek/mt8195.dtsi                 |  4 ++--
 arch/arm64/boot/dts/mediatek/mt8370.dtsi                 | 12 +++++++++--
 arch/arm64/boot/dts/mediatek/mt8390-genio-common.dtsi    | 77 ++++++++++++++++++++++++++++++++++++++-----------------------------
 arch/arm64/boot/dts/mediatek/mt8395-genio-common.dtsi    | 21 +++++++------------
 arch/arm64/boot/dts/mediatek/mt8516.dtsi                 |  2 +-
 19 files changed, 126 insertions(+), 86 deletions(-)


