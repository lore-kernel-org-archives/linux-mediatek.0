Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBE6606A336
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 10:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IOfENBr2;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Dmzjyp6/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=U864SGbGgS3BynghaGrSMZfO9Dg+vjm6vnmqdPSbZG8=; b=IOfENBr2X7eVyDqb1cRuUAjBZV
	DxZ+6Q8qtYIindh27BC5IqdsoEsQJ9zt1wMw4aIuLuWZJYvBn6AQTIIHMXax9ifE2tfxTG9U/QhNm
	2OfNe3FIcue+jmACzuaxBMg+VN/7qpnxdhzmt8GFmdlT9b/PglsQm7O8FZrDUtmFExOVZMngUy7is
	T+/TruGBsA3JL5HOO45ePBP0QxU+Q58ChetjzkaXdrrYBnIuqw60navb5RWa6Oxr6r8LdbWGwmxEc
	VZffshavqeDIs3BtN7j1v43zDYUvN1vA2oM74749VI7+P/o9zN2G4HbuWhTFDp7MiSVpOUqdz18bF
	XwMtYQpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb1c-0000000EV3T-12kr;
	Thu, 10 Dec 2026 10:05:20 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb1P-0000000EUv1-45O5;
	Thu, 10 Dec 2026 10:05:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897104;
	bh=l/mpNZge13Z9LywUJE8ZQYn5WF+JEuWhXNKz04wW6fM=;
	h=From:Subject:Date:To:Cc:From;
	b=Dmzjyp6/L3diHGXwLx0Dig+3g3RIYFGcq2LzPhZ9vFT+mYkQLqfZmaMZHIiTHxCmE
	 WS2oRe4cPMROZA99QN58lEURMfZEASPvKEJcCCJ2Sed276avGRRKL/n2ym5yrWHvfd
	 Q/to2EQExpHbGa1xZFWEiaQTbGkeEgPoDbz+fqJOzY09hPNagnwEeRmHuqrndTkI+2
	 +F0Mf/adafI/EfGjFFX24lZlYn5IuvaQOe2135gJ/1gx5WMfECLkTMyKuMvcoED/cd
	 ZfQyDpxK5aIZj5QLMflpL6anJJdP9oLgmLMCdpDyay+6KR26t7eFLwHOShgPwM0zkb
	 6opmC43KbzW4A==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3E31C17E0223;
	Thu, 10 Dec 2026 11:05:03 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Subject: [PATCH v3 0/4] Add USB support for Mediatek MT8189 SoC
Date: Thu, 10 Dec 2026 11:03:48 +0100
Message-Id: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwa6CMBBFf4V07by0Ayhl5X8YF0MZtYlQbAvRG
 P799dW3MCYu70zOufcpAnvLQbTFU3hebLBuTKHcFMJcaDwz2D5lgRK3SpUShtioRgP1PcyhgzB
 Pk/MRCJuS6rpSu60WCZ48n+w9iw/HV/Z8m5M/vo6io8Bg3DDY2BYj3yPkDpRa/AEXG6LzjzxsU
 Zn4/+O3DYsCCfWu0tShZNNUe+OuV+qcp59UlLULvqvKrypMKi1RmfrESMZ8qtZ1/QU5UO1bPAE
 AAA==
X-Change-ID: 20261130-mt8189-add-usb-support-a283a5541769
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 Mingjin Ge <mingjin.ge@mediatek.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897103; l=3439;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=l/mpNZge13Z9LywUJE8ZQYn5WF+JEuWhXNKz04wW6fM=;
 b=FVuLM5eQU7yzappLXrfFCdCYYJbhJ42NazYX4jiRZMuhnxbrcVQ3cVpvFnQqL9TEIfe5kVoq0
 irf4L+goM2rDLHbb3745+nRjYdg361l6XeK6mkmkssxJEUSu17L/2gf
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020508_213139_CB22BBF5 
X-CRM114-Status: GOOD (  16.84  )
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds the USB support for Mediatek MT8189 SoC and its
variants (MT8371 and MT8391).

The MT8189 SoC has five USB controllers, with different
capabilities:
- 0: Supports USB 3.2 Gen1 and USB 2.0 dual role capability
- 1: Supports USB 2.0 host only capability
- 2: Supports USB 2.0 host only capability
- 3: Supports USB 3.2 Gen1 host only and USB 2.0 host only capability
- 4: Supports USB 2.0 host only capability
Only the first controller (0) is behind the Mediatek USB3 DRD
Controller (MTU3).

The series is a continuation of a previous one ([1]) that was never
completed. The review [2] points several required fixes but no new
revision was sent on mailing lists. Though, the MT8189 compatible
was added later to the Mediatek xHCI bindings as a patch by
23bba7f33bb1 ("dt-bindings: usb: Support MediaTek MT8189 xhci")
but the remote wakeup support changes in the xhci-mtk driver were
not submitted.

About the differences with [1], the original patch was rebased on
current linux-next tree. Its title and description were reworded
and the SSUSB_UWK_V1_10 definition value was modified so its matches
mediatek,syscon-wakeup parameter value defined for MT8189 in the
Mediatek xHCI bindings ([3]).
Since only one controller of the five is behind MTU3 controller, 
as stated in review [2], new patches were added to add the MT8189
comptible and the remote wakeup support for MT8189 in the MTU3 bindings
and driver.

The series been tested with a kernel based on linux-next tree (tag:
next-20261209) on the Mediatek Genio 720-EVK (MT8391) and 520-EVK
(MT8371) boards.

[1]: https://lore.kernel.org/linux-mediatek/20251203013521.2038888-1-mingjin.ge@mediatek.com/
[2]: https://lore.kernel.org/linux-mediatek/a709ada6-eb68-4609-ae8c-b3bb8bcf01ae@collabora.com/
[3]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml?h=next-20261130#n172

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
Changes in v3:
- Rebased onto next-20261209
- Split the indentation issue fix in a separate patch (1), so it appears
  explicitly in the series and with a Fixes tag (K. Kozlowski, Sashiko)
- Link to v2: https://lore.kernel.org/r/20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com

Changes in v2:
- Rebased onto next-20261202
- Fixed in patch 1 the two issues detected by Sashiko for the
  "mediatek,syscon-wakeup" parameter:
    - new MT8189 value description
    - preexisting enum indentation issue
- Link to v1: https://lore.kernel.org/r/20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com

---
Louis-Alexis Eyraud (3):
      dt-bindings: usb: mtu3: fix mediatek,syscon-wakeup enum indentation
      dt-bindings: usb: mtu3: add support for MT8189 SoC
      usb: mtu3: add MT8189 remote wakeup support

Mingjin Ge (1):
      usb: xhci-mtk: add MT8189 remote wakeup support

 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml |  4 +++-
 drivers/usb/host/xhci-mtk.c                              | 10 ++++++++++
 drivers/usb/mtu3/mtu3_host.c                             | 10 ++++++++++
 3 files changed, 23 insertions(+), 1 deletion(-)
---
base-commit: 0e01c5826b375c5eb9268316519dc8a052d78556
change-id: 20261130-mt8189-add-usb-support-a283a5541769

Best regards,
-- 
Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>


