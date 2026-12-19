Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9268606A696
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 15:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ngHY9rKc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxKzgcBl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/48EWTN0oOig7niPeB7lgluko+x+uCGK2VjR6ahdIAY=; b=ngHY9rKccUQz5xeXQ7VUFBa2iz
	Z8nVjjRyTa1OA0I3NGk8ZQ1P3VbVDuKGg/iEld37mDtt2yhVhJsojf25S8VgdNuJ1HIVSFjvck/QD
	5TWFSKbipIcrwWNZM5FH6kUG+9lodbcdD9BgTu+eh8VgF1FlDTyV7Px7JMTep9Y2jZjl4reu6g1dN
	E3052J1gREM9KOCeXJiSkoqDEhVbxzxRf05+nd48fMqvf7Y89KmmvGrouiNwA6+JiQCHXXI3oNJt2
	WoR5lvVsz5mWXq2IrW5MFB5i3BV9To0ky5wvkmiGhFyq97svUf98pu+OUcA2udPKfuo0JA3aGmJ1B
	r3PP05Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xew0b-000000050Wb-2ETy;
	Sat, 19 Dec 2026 15:06:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xew0X-000000050Vr-1w2W;
	Sat, 19 Dec 2026 15:06:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF7E2415BF;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797692760;
	b=kNCSymzEGbKlhehJS1G6un3WAEsatTZBl0vld3mnTijn7Quph0nIuVwtI9P8Ls5cWA+H
	 jxdo2HRlU+APcvvXNnnHwDzdaWq3QlgmTFpntTYTfi9y5HILGlBqKNI/ZOOi3iv8zjMMd
	 TGdrXvhLX4JX2a9lMN03ZS/t8kVIbjRlts/fuWnYuDI73oFuPAbkf/LtOwkXP9yVeDXB2
	 VeM2Vu1z8Hj0tgMMkWjAv0ptYUI9NSzszc5hwwTNEZOIIHtbjfBmGskIlLZAZoA89F/yX
	 zxcGkTR4oVlsELTuwrvWYFgXrZDYwv2191IhYgHBKkn620VvbdZNQucVN2rTH7CSkbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692760;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/48EWTN0oOig7niPeB7lgluko+x+uCGK2VjR6ahdIAY=;
	b=SAi2pcSuWTkaO79F3vv18fNWq992z18f+F03CJCsozUXmnLVs3UKCryiW9QeYDT+TosQ
	 MhL3w3aBNSx3Rrg4bpZlbtlWoH0UnjGujVzwV0iixFZfPXHkYdnqaopbzpPaAZyt6KRbB
	 HYNE7vROUW3yL9FHH0ragrQKlL4NRTnlnNOG56eiXVPB1fyUDE/uCuHmb1dDD1FxZfTL2
	 1dTQHl16EBj2q2FhSD7qGT4ltx6LLzMqXcE2deZD535YOGeioqkiTNWMQWszBEhhp4mYb
	 Gjs/3BnFO6AGa5gDakEZEoSTFvq0KHSuPHBn/dz9642wLz0Hv8G2Iiod74XOuG8I9/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DF1A1F000D9;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692760;
	bh=/48EWTN0oOig7niPeB7lgluko+x+uCGK2VjR6ahdIAY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HxKzgcBlcfhEC/BsVGE6wkDK1Re924mbZYo4EvFb5WxSmvZV+TddDA5VtjtKbIW5L
	 eN9ua/pj7wJ/eKbN8PnokGw2YeAwbAHNkvxOvsh0KNxWECnPM7rL5abiXVm1GqI56x
	 YK9MNhgUHgsrpxzlmmdHYRShit3t6QohphA8TzCwM1ajcaoJt7+RpOgja5n0QCZgLO
	 HkpQI2CiALp/1E4jXgli8SRcXSltkgo/J509hpX71j8HScwqEVYPp4Cxtorqo24WsR
	 B2ZcT8HNgBwfOBPCvfOemBrcRae53Sb2ZhLfWKZQeTgffv+NbZizt8P44Pl5LXrcBF
	 nQcwsOW3VIXKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6286B558FF;
	Sat, 19 Dec 2026 15:05:59 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/4] iio: adc: mt6577_auxadc: modernize driver, add efuse
 calibration and mt6768
Date: Sat, 19 Dec 2026 17:04:56 +0200
Message-Id: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBCF4VeRWSfkgHZ5lWhhNtW0sNCKIHr3r
 JYf/OdcECkwRajFBYEOjrz4BJUJcJP1I0nukwFzNApVIU1hSml7JwfSaDFXttIVpHwNNPD5XTX
 t77h3M7nt3cN9P2qjv5ZsAAAA
X-Change-ID: 20261217-6768-adc-fe52a201a959
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Zhiyong Tao <zhiyong.tao@mediatek.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797692758; l=1196;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=66PtIHGWlhSeqYVv9aQlQEfbFPBB1wFtXMHptgL4XmY=;
 b=VwgM93QVjeJG/zMjY9tyTaTIAdH2YsdWxr3gcC7sl5VjCh3fuYmRfAPY3yz5NqAe9Cj7bHKdI
 bk1g7pbtU7uCtjGz1a3E09uHwaMtiWTj9OBF+sYcGCWEWto9EC1719s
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series refactors mt6577 auxadc driver to use modern kernel
APIs like devm_* and guard(). It also adds calibration for mt6765-compatible
AuxADCs for better results. While thermal driver already has calibration,
it applies only to SoC-wide thermal. MediaTek boards routinely have
external board NTCs connected to this ADC. This change helps to provide
better thermal reporting on such boards.

Tested on Xiaomi Redmi Note 9 and Realme C3.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Ben Grisdale (2):
      dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add support for calibration
      iio: adc: mt6577_auxadc: Add efuse calibration support

Roman Vivchar (2):
      dt-bindings: iio: adc: mediatek,mt2701-auxadc: add mt6768
      iio: adc: mt6577_auxadc: convert driver to modern APIs

 .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml   |  22 ++++-
 drivers/iio/adc/mt6577_auxadc.c                    | 110 +++++++++++++++------
 2 files changed, 103 insertions(+), 29 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-6768-adc-fe52a201a959

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>



