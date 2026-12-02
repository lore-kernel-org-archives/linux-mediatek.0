Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CD5606A339
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 18:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jm83PMoi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjX7b6XM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=a97qq8GrspIesaBFkLG3CXzBndUsDbOh6ZyQShJe22A=; b=jm83PMoi9J0WLl/7e/qyTaaWsG
	H3Gqx73q/D8cffZIgdBZgu/zRVcJMg56wsXdKSnrhFAWGK6SiVSP7DfsJMUAszkc9EqQfQLdMQRhO
	PasgBrJEUe8BrWtgHO+GZspISE2ArNznzvWSfGmuNMpY7YVy+y/EMFXlrJLj3X+viAkM6gb687JXH
	YAdPo7xlVepcJfeJMOFSsmx9rjIiL8G8xTo4lJo8qfhyLfadt67NPytgRJ9AUk5ugwiWNmA6EePbl
	jzQBJU4pgvNlazjjCZrp4RlGjvUYkiXAeH3PQEy8CeNaTsZiRdQEgjOmuQs1C/AQ2jO5IzrZsPEX4
	L6Nw3Jdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqY-0000000CVJA-2ipi;
	Wed, 02 Dec 2026 18:14:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqW-0000000CVIP-3pf4;
	Wed, 02 Dec 2026 18:14:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E18A436F2;
	Wed,  2 Dec 2026 18:14:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796235264;
	b=rXiSyGOuHU2ES2MLJIDjyJOG5eH5JFFVZ0jWW1iZp3XzOqmmCDYjySX0EPwKH81ycVmf
	 Tj69dtkH2CcmB9WCvZfTPsGoFYlUMIy4PH8mknOP6Bvk5d3DfIwFRiJDRfEAMXLqIhF2Q
	 icx/kI6eUM0OwZDxEC6xXQgQjXTh9H+QxnMQxObf0SCo3vvV0TVJUonLTI5HAji5sBx39
	 tfvOFimeV4gj9QNiFHHKs/c9QgcEPBoEG38Q8LnXp2j05aA72AVL2JeJRjaf/t8FuTqlD
	 BZm8ck+vrkOpwYtGDnvJih1ZeHR6zRaJqQvZvtKwXqH8p6j+DWxHAZ0xeQGuZ5KMhUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796235264;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=a97qq8GrspIesaBFkLG3CXzBndUsDbOh6ZyQShJe22A=;
	b=3ETQjhl46hKVLyYt8OLPWrxxS/U9S5m483JqHOHQmz2quUdzlfb1EGRKpcYtDQH/2V2m
	 hRNVjojuQUqdnRMFkXZFQJ04nyH+MJhsw+0gffHaL0W78JGchnWV7V4V9/shvkjTqoVa1
	 k3P71EqCl8fr2SYTLhwTEiV4biHEotgDdn00SUGYaiaHChRpTNuhCW9jEOuysskpapMp2
	 RDTi1eYtNSvro/wMmx6YRw5L2kfRU6c5rCfPNpPJAb0mbDS1j2Rtzgg93ph4mYQ+NTZs0
	 f56zwiI2ClKzSZw0jQhCovySHVibCq3eG2ANw1Yrmp0JoA9wE5PdAohq5kfgpyn2GCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 716D61F00893;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235264;
	bh=a97qq8GrspIesaBFkLG3CXzBndUsDbOh6ZyQShJe22A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XjX7b6XMBMaki9Cce3cgVoW0ZapiAX/MsGBqLTynOzg++qjnt6OKfW3aGOOfRMf6H
	 Vxxfp6AFB2TKExcKyRajNm1SiKUjgxXouzLl48X/5jnC0fyPI4+8HeR+wCshUctPXv
	 RA6qHMKtaFkr0eEp/rKO/3k+OnKlq1VdTppy9fkaDOVbbKrBHtw/E/vebNhSd16Nx2
	 ylgscOx7aczpuXrWCUDqdiWQS5t0UkvAqXY7Xc4dKzRwhRY9Ep8mYI4NutVQiimpYa
	 nuiDQttGjeIdigh7B8+ygiaLKsiEQm/Ele0AF0Y8Rxzr0uxg5rK/4jRB9H7ATC1XzA
	 B3hG0ub370vFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1A1D4F5D0;
	Wed,  2 Dec 2026 18:14:12 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/3] memory: mtk-smi: mt6797 support
Date: Wed, 02 Dec 2026 20:11:45 +0200
Message-Id: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFrZm5prlucm6mbmmSSZGpqmWxqbm6kBFReUJSallkBNio6FsIvLk3
 KSk0uAelXqq0FANLS6sBsAAAA
X-Change-ID: 20261202-6797-smi-eb4b559c5772
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796235251; l=1032;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=Acuwi95YTt3oFFW0rnI0yQbBLI87E+uAZa1xz7AkU4g=;
 b=4W7gbTErdEaT5AviWpmNdC9nN+sCN27BUycwuq8U6su5BWi+EcQn33QWpeUz3bUUax4hs4H/S
 BZ6pg2+vtMxDuWjCg/9m3sF/+xjE2t9AhFE/TxqkZaHJu4zONAi2oiB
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds mt6797 SMI common and SMI LARB support. SMI common
requires both dt-bindings and driver changes, while SMI LARB only needs
a dt-bindings update as it falls back to mt8167.

The support was tested on Xiaomi Redmi Note 4 (MTK) with out-of-tree
DRM support.

Based on Krzysztof's for-next tree.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Roman Vivchar (3):
      dt-bindings: memory-controllers: mediatek,smi-larb: add mt6797
      dt-bindings: memory-controllers: mediatek,smi-common: add mt6797
      memory: mtk-smi: add mt6797 SMI common support

 .../bindings/memory-controllers/mediatek,smi-common.yaml |  5 ++++-
 .../bindings/memory-controllers/mediatek,smi-larb.yaml   |  4 ++++
 drivers/memory/mtk-smi.c                                 | 16 ++++++++++++++++
 3 files changed, 24 insertions(+), 1 deletion(-)
---
base-commit: 053e91673408465255387720172bce7c2ba20404
change-id: 20261202-6797-smi-eb4b559c5772

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>



