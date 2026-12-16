Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84381606A322
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 14:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k3zbXFjG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHQjB7gF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0xdOF4lYQRfs/cUSjXBGTe5gDXRBTTGvk64JjNdo5pI=; b=k3zbXFjGQUyoswASRxtXxXd35h
	BWoEBU9z2W0hH0d4vEKejpIF/jT0AyfhAmEQA/we5E/ANtzvsbh5bRqUGNTvnFVGuldkQVA1N9kCg
	tP12StKikOBGoZOV3k2aHK1kZoeMdwplOCYturFT7MNcYTG4Cz0ouywCOjoLOWELOg+n8V3/oDmXP
	Edr/MIcjK3IGmU1qlpa4aAfQYGN+HDOX5juYMGNMNq9ZoYTypx3beuiuo6GQJ81YaBS43xvY8ZWy+
	3BcU/CDXAat3j/Y42v1noaFKHUYMLDDTsHL+xliaa0yIcqWZMfPvFW+tikAVCSJ5eKiG3DzR4mNo2
	IQ8zcvjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpc3-0000000Dym2-0ckd;
	Wed, 16 Dec 2026 14:04:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpbv-0000000Dyih-2oXs;
	Wed, 16 Dec 2026 14:04:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2259E40355;
	Wed, 16 Dec 2026 14:04:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797429843;
	b=UHPSJKC4Z1Y8EQvHN5OyTDUmfCOaRGGNPvh0JJa3q3osUtchvXZvrAT2SH5YHzFIUpEq
	 MJVTpanyFs3+fWufZPm1lojEVtH37cmhd589SstpylnNxA3Zj8Hap0h3NioNMLLZsyoVh
	 RtC53DGX+sCPSVJ7rAVGe5wQ2v5wu0HSTbVRJfhXXI2434bBRLgecbDLPu3b62rKHbpb6
	 AJ/bLl545GGuiomeDexrAhS0xsEcAqow5FJ9OOSC8h4r9DUaLw3bhPYgdwBJFefmV20WA
	 giLi9lfg0q13uRIwnfZ4y4qm3P7OUYZUjObtC6j0c2kWGdB0HbWwqNYOOksZpUgLeEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429843;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0xdOF4lYQRfs/cUSjXBGTe5gDXRBTTGvk64JjNdo5pI=;
	b=MGfe4aEGgHi4IP8hvD1fK8wjgqJYAqQZKVNLJR4Ksz7cJQKyFQuQxVU4Vl7iAMjSQeMA
	 pne1IFGqZx+N6wFEWc7bgy4MFjtydBG5JwBlX9OyPkPM+C424mRN4kWZiWwgMrvZrOpF+
	 4lx+yBLoa1EAFwC7tJC5XNvGMaJ2qmaXJ19Xrj5mCePUKpyagwxRg9Hautie7Adit9s2o
	 gS2MAwPAniEUKEQxA/aLz0kY8bKN6YB8y1DPNXuMSWADiNOo6OsRSYAbmGC3FXY3JYx6G
	 2P4YBh1tVJ8Jqj3I3+tqwAXjujj8tET9ONChtoOVP2fCQHSDCTrAcCV+l/NaHf212Jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 796D71F00936;
	Wed, 16 Dec 2026 14:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429843;
	bh=0xdOF4lYQRfs/cUSjXBGTe5gDXRBTTGvk64JjNdo5pI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LHQjB7gFKc7VyGItODJ7cUH7mE2jWaKiPfhlW4Rp2MNiw0EX9B5QP84kptw6mMaxq
	 GEsZ8CIhtcAz4h6IpCbEN1sw93sqLbImJkKr28hLuOuU19bhrRgva4uzicc0yyK/O2
	 v4ckcsrMFHFTpjxvQDZ8oFe2BNw0uYifLIJFt5/fql/IRsmEmywdi3XptwzoBd/3Vm
	 IlJs0XRWep8M7tbH0FRfrNuoxfCR1xl1mVLMhTKRZ+BtJanSiZztQxjcGVFCQvX746
	 OULpwxUBkXcpk7GOWygxoZy6jmspNjUkBP+fhA1A38t80OZvx9rfgUObahS0anUMDm
	 TOMrVetEcRyDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA72E54734;
	Wed, 16 Dec 2026 14:04:01 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/2] pinctrl: mediatek: add mt6768 support
Date: Wed, 16 Dec 2026 16:03:00 +0200
Message-Id: <20261216-6768-pinctrl-v1-0-aceb5f9fb2fa@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVpG61yFbGgBiNS0iIScXfF8
 i3+vyCgJwxQJhd4PCjQ4iJEmoAdGzcgoy4aJJdaSKGYzrVhKzm7+ZkZpZAbW7RZziEmq8eezm9
 X1b/D3k5ot/cB9/0AxDwbKXAAAAA=
X-Change-ID: 20261215-6768-pinctrl-855e08c9b470
To: Sean Wang <sean.wang@kernel.org>, 
 Yassine Oudjana <y.oudjana@protonmail.com>, 
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Andy Teng <andy.teng@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797429839; l=998;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=nFVe/pwuJoLzBJZ9GdCXs8fxHZPfapuwpbnVlY3OUdI=;
 b=U0pam2Cn3ycVj9oLeC3vg0QmEB5ybeYicHw8Jdg/SLpqXJu7h/PKq68kWQRDI4aWhXFKTgGRe
 xu4agtbWtyZCuNjfxTAbklnqRv0+tTfJog9RHf04kNsntf++4PR118V
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: rva333@protonmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds support for the mt6768 pin controller. It was
tested on a wide range of pins on Xiaomi Redmi Note 9 and Realme C3
with no failures.

Based on next-20261215 tag.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Roman Vivchar (2):
      dt-bindings: pinctrl: mediatek,mt6779-pinctrl: add mt6768
      pinctrl: mediatek: add mt6768 support

 .../bindings/pinctrl/mediatek,mt6779-pinctrl.yaml  |   33 +
 drivers/pinctrl/mediatek/Kconfig                   |   12 +
 drivers/pinctrl/mediatek/Makefile                  |    1 +
 drivers/pinctrl/mediatek/pinctrl-mt6768.c          |  809 +++++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt6768.h      | 1723 ++++++++++++++++++++
 .../dt-bindings/pinctrl/mediatek,mt6768-pinfunc.h  |  958 +++++++++++
 6 files changed, 3536 insertions(+)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261215-6768-pinctrl-855e08c9b470

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>



