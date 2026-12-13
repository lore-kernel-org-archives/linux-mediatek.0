Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF11960707A3
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C7NfHbwi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wt/LecEz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NlJNc9zVxGghXGfTq+t0FEuY6bb16RrCV38kGymzcTg=; b=C7NfHbwizcyraCW8/V+QDJj2ay
	uftZzXYzjhrNWBQP/tECvHArxbPoX4Ds1DnMtUcusqYwJr69gl7qys1J0IWLS3F7qy2d2qzxtIgXS
	auQc5hLK+JWFTnjrVzu4/vIfBwD1QlKYmI48k6k4C2TJGbEL4b8sGYHK96ghaYVyT2BjiIYrhFrSJ
	+rLUBD/sFAIdl+jBy5IKo6NBtA/j4dvhxOS1sCUhxn0Bvc0uifLFvzeDg6PAU6vVMhYwNmBPbDiOE
	cF8LWD3sBKj3/ogqi/E8pH9yM4UrTtGi7MI9/J0fLWPdJ+q+jTn+r71fLoCmD0LlK8/XxWQp+h9Wf
	d8WoodEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf32-00000004CeE-1oOT;
	Sun, 13 Dec 2026 08:35:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1j-00000004Ad3-2y1I;
	Sun, 13 Dec 2026 08:33:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70E3544F89;
	Sun, 13 Dec 2026 08:33:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150831;
	b=d60lncN1OePeTVfST6GEtzaYb+EOeHmE+06DpQ/HlvKNymou0m5x2kX1m3p2npWAytzQ
	 wEGBRwut+/rcaV3RiF70VZzzt/820fW05vbDQ+yWlMhGi/EzLZ5PcvZEuZFbjmiOQHVKV
	 ruPQ8qyM+6kYsQe+UrjrPkehM91g1FUQwWtII2JfcEi3ZezRg2BOEWS4WTLZ0qkY0TB1i
	 WPwtMpumqmgNAdLs0xUaiw2XKfTzSO+puLqGf9BX9GD1inhRMDOwXX/D94nDhJOw2US0q
	 DwbLI+5CJ6oGq+1UEoHqw7k2PuzRVIB1jn+si/3tLhDeMJ08bCgJZWs9xmsBPVN7O4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150831;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NlJNc9zVxGghXGfTq+t0FEuY6bb16RrCV38kGymzcTg=;
	b=Ndz+coz0JXNqZHDwlSHlgR72AxvD+Fpqmbq5tYrURjVYZ5DihLh+9JI4oS4V3DumcYiR
	 rkIGJQucvAITXov07ZhB+BadWrT2LvaVzrasj77Xj6Gv32YZHBcvJ5to9ckOYFaVwQXur
	 7kRSMA/04431L0pX6mjo0pCG70eiWrdUxpZPLMQClCTaHz6MZTLPFnrqfi5YDxYevoFT2
	 6FrFSwleQeTvn+HgHlmy4wUP0IPKUMt+YnbvJeYQf9NILOST5OrCyNoeuertBcOXbypbM
	 y76WDX+JIW9ES9eDvg4mBRJybef4cDnuUwjJKHHzZW5V2K9HpgaFpmd9It1/pruYT1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD8E51F00936;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150831;
	bh=NlJNc9zVxGghXGfTq+t0FEuY6bb16RrCV38kGymzcTg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Wt/LecEz7lhnXO71aqyfEu5r2dgW1Tib0SjlNqvp/yIDo4a6OsWa1vJJanK8weNBX
	 DZX++BurtxvzT5wQcTLnp7XllAn2r5Ug/hyVh+IrLQ1ZWk3n/JPf0SHuQat+aFjXq7
	 mhdF+UpK/tXKm69BKXM9jXJ8IiVyAMonGZYfuYxC/IVchGF2CyvY9FJ/C4fEnD2sA8
	 8SQbw/dcmD+DYKH6Hr16UXqFvIkpRbe3+RNCNWKBtyVHmqPQE9TAMB5kdmFmoWdNew
	 jl7VFgpZdIjS/PI1/sIm3lyHWuLHFXL1b+kZQrL5XB6z4CGrUvL3aS3vBDNeQjJyBc
	 F+fLpcT3p+65A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B301532DA;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/3] spmi: mtk-pmif: Add MT6983
Date: Sun, 13 Dec 2026 14:03:48 +0530
Message-Id: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3USQct3igtxMXQsL08QkY6NESzPTZCWghoKi1LTMCrBh0bEQfnF
 pUlZqcgnIBKXaWgDr1cOdbgAAAA==
X-Change-ID: 20261213-aries-spmi-885ab32a965c
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Hsin-Hsiung Wang <hsin-hsiung.wang@mediatek.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150829; l=1322;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=wXbkE8t4vSE3WNSn1zR+5A68gFtoLooPPplSl19GgNs=;
 b=Dh0a3oy7h4YmjAeTRymSZY1RtB0i0CR3NbFsbjUeIwBtq2gUGYQsdgcstNEpMj4+GIsgZurl0
 MpQZuOWmpDMByhHFZTS9AGmyiYldsCIv2DXHXGpnkPNE3lnyKEbSihd
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the SPMI controller of the MediaTek MT6983 (Dimensity 9000), with
its RCS interrupt, through which its three PMICs (MT6363, MT6373,
MT6685) signal interrupts.

A fix first: only the first RCS status register is scanned until a
consumer maps an interrupt, so slaves without a driver keep the
interrupt raised.

The fix for the acknowledge of the RCS interrupt banks was sent on its
own:
https://lore.kernel.org/r/20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com
This series applies without it.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (3):
      spmi: mtk-pmif: Scan all RCS interrupt status registers
      dt-bindings: spmi: mtk,spmi-mtk-pmif: Add MT6983 and the RCS interrupt
      spmi: mtk-pmif: Add MT6983 support

 .../bindings/spmi/mtk,spmi-mtk-pmif.yaml           | 26 +++++++++++++++++++++
 drivers/spmi/spmi-mtk-pmif.c                       | 27 +++++++++-------------
 2 files changed, 37 insertions(+), 16 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-spmi-885ab32a965c

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



