Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEF6606A684
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 08:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vipxQJMo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H2HPtlRMhv6VTOrIkHsSerBrkz+uB/12ttrvN1/dDLE=; b=vipxQJMoOyFE1d+ujPAIiMMNAi
	cc5jfv+xM6bCLMVBrve6b0Xj2XbMtzCp5dFRXs6hILMGq+aXIYD4xhGR7PVROacWsyumMPHs43GFq
	lt0pbSsTch4btMAb9bk1Iy5XvD9QLpX7DCX/CuxgzpmvLx5dVzp5Vizrb/Py5EXVhu/93fT4h2ZTm
	63krpsEhmKlH1/dVznChSw1emZmHDD2EitJacf/8k3Ap20SFXxWvQpgXC6yCm1+fuLIF7+o/Ah5fH
	MWN6UfA1owrIDpK36WPjdy9spv2m9uQulwmFmwveNHBoMjJH7TdhK3j0hiuwNq82uCVxk5EXhr/QC
	48MQ0jpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipJy-00000005GqT-0UrH;
	Wed, 30 Dec 2026 08:46:10 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipJv-00000005GpW-0MYl;
	Wed, 30 Dec 2026 08:46:08 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 6E23020076;
	Wed, 30 Dec 2026 08:46:02 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Date: Wed, 30 Dec 2026 10:44:37 +0200
Message-ID: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004607_273837_B3D90F3C 
X-CRM114-Status: GOOD (  12.55  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Maintainers,

Please consider this two-patch series for inclusion in the MFD tree
following Devicetree review.

The Volla Phone and Volla Phone X use the MT6370 to drive the rear
camera flash. Neither board has LEDs connected to the separate
indicator outputs. Omitting the indicator node causes both device
trees to fail validation. At boot, the MFD core also registers an
indicator device without any LED outputs, causing the RGB driver to
fail with -EINVAL.

The first patch makes the indicator node optional. The second limits
registration to boards with an available, compatible child node.
Neither patch changes how the camera flash is registered.

The MT6370 binding passed dt_binding_check. The missing-indicator
diagnostic was resolved on both boards. Three unrelated charger
diagnostics on the Volla Phone remained unchanged. The MFD, RGB and
flash driver objects built without warnings with W=1 in both built-in
and modular configurations using Clang on arm64 and GCC on x86-64.

Testing under User-Mode Linux with a simulated I2C adapter reproduced
the probe failure before the fix. With the patches applied, the RGB
driver bound successfully when the indicator was present. No indicator
device was created when the node was absent or disabled. The flash
driver bound in all three cases.

Earlier testing on the Volla Phone confirmed that the rear flash
remained available with the same driver change in a downstream kernel.
Testing with indicator LEDs was limited to simulation.

Thank you for your time and consideration.

Yours sincerely,
Erik Inkinen

Erik Inkinen (2):
  dt-bindings: mfd: mediatek: Make the MT6370 indicator optional
  mfd: mt6370: Register the indicator only when described

 .../bindings/mfd/mediatek,mt6370.yaml         |  1 -
 drivers/mfd/mt6370.c                          | 25 ++++++++++++++-----
 2 files changed, 19 insertions(+), 7 deletions(-)


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9

