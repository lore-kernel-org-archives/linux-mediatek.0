Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3200A606A688
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 12:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J+o2MBV9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEkrxhf+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=23zvRXYRPqnIOwpelp8OwF66OsY0+NiMEIhuw6WpPTk=; b=J+o2MBV953S6uc0YI9xX6JeghL
	wF+B2x5cz8AjnmBpZn1jjpXCIuh+XG2FGXS8FMJJETKvXs7V3yf/Am2l3+R4HqA+JrHNuombcyvze
	143EADYW2mCGjIUDcl2aYPb4xNqNdnKJ9uAhbHq39wjGEWzbqgiyJbVPKxCHcsKEuZBop6OTAAfSU
	YrnbRuvIt2gtbfH1kU8dXfVBpn3CdrPMCjp9WrJR76t65QSAOvnD1xk27gt1AkSLWc+g6T1/K1u5v
	74gpdAt5lShDuYcn3rIjScQVrYROVwcKMeFATnVwGPDiInkqzt+5MeOd11UAJyFGcPYinBvExULi4
	gEQtFjrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5XK-0000000EVWh-3cBk;
	Thu, 03 Dec 2026 12:03:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5XJ-0000000EVVc-079x;
	Thu, 03 Dec 2026 12:03:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57E1F44D1B;
	Thu,  3 Dec 2026 12:03:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796299419;
	b=GlbndQnP4korWTGxTmXYE2u+nv/w6qKH804BFseIzmOyjdRQnaVTya+J7tCeVN8NBSoq
	 wIxkyzCd0rJuFoCrGwG8Q8Af50G9JnrHErJEEbQQGDrLNjkjmtutejTR/WmNt5JHuvOhd
	 LAD1Vh+VanqQFvQR51wa4KT2bR1/MCf/5MAXLuzQxzAHhIzMqW9+kJg7rusK6AolKBW8N
	 v2NiC9akbNOUHyb6SMnJPjw19UpcArWK6M9jFiRBhjHJv/5ModEhM/gkMb5RmyRspAm6z
	 TJbYGnBJYd2pXQb0mgUKYV+ESn69qfLD0pby4iPbynKNl3JyYbiVH3HQeR3R+9fJd6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299419;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=23zvRXYRPqnIOwpelp8OwF66OsY0+NiMEIhuw6WpPTk=;
	b=toeUbX6m8gmn9mTjHjscL2chAF+amW3rfz1QVPqo5F7B/J4fLyl6eHlSVInb119l6oqg
	 H2W3K3NV5Rq9fR0OLnYyetU8zqomKd6a1/evEv0Nn11Mie451qhe2bZY/FQ0RPbLytWvZ
	 AGHV40ydNSdr4zzKWzDTZcAthhwbhA5p9qGdNZ9S9IkBveInzCUGyxJA6cZctJUq9NN8q
	 +TAGpYemDy16GF0IZetEcMR/6UQmc7AoZb2lupSLpr+bCItGi/3Ip+uNZuOtDYxnEzBLz
	 iTR9pSlJImKeUouVGkzszPPn2+DfGfIc9ekFpqStP+4NZtZyrKG+B+2rWp6JIHRuwEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C2341F00893;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299419;
	bh=23zvRXYRPqnIOwpelp8OwF66OsY0+NiMEIhuw6WpPTk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YEkrxhf+oX0/c5wFO670Y2qvPub4SRCJYIy7SKN1HON/etGTHz3Vw6ZV+OEUO0XPY
	 2rOl7y7rBxvCmiLbtSTwz+5KFROSjOkr/g7GIFtVED3CFEUEhabcUjm84UoLTYVYrg
	 bI7gAWuSt9zP1TdofvIx9Lfr7YrFS3pIcGynYjJRc4r3V0xJofNOo6dCnkkgmTC/Li
	 gDqiWAcx3tJ57KB1rImx3qR+M1zdzUT5cV9pH1HoioUDYqZtvrVLWpXyL95RiHZbmv
	 aJgZtS6w8u9LhBoNEQMEKv1P6uKFxbYcsKGYzMMmVLovetyisvPa0PewpbR4jCdfCK
	 oYwYeFV1YOOgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F30C94F95C;
	Thu,  3 Dec 2026 12:03:37 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Subject: [PATCH 0/4] thermal/drivers/mediatek: Sampling mode, mobile
 calibration & MT6797 support
Date: Thu, 03 Dec 2026 12:03:23 +0000
Message-Id: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTtJqZGiVzEuCh1gCD/NTDEmh
 LtbZfkt3ttBSZgUHsUOQm9WXpeM8lJAO/ilJ+SQDdbYqrTminOq3N1hGkhmP6FuMa6SsLmFQK4
 23nU15DgKdfz5j5+v07o1I7Xpd4Pj+AJIDxjoegAAAA==
X-Change-ID: 20261203-mt6797-thermal-support-b5dde780a7f8
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796299417; l=2472;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=RBUMpoK6O9NjQ2DfIq8kTlN97w/gGDmdhDzTFedQ9Ks=;
 b=1lhxUfkstc6ojS3HFesuVkDVyTw7ikQ9c5LqVFADaqk+AbcGx3ttf1rsOFKyGss5mXbgnaIE9
 O3vuO+ShldWDBdivCzJF6J4i9h9btwbJ9WR0H5ha+cvY06xp+JwJHCM
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds support to the MediaTek auxadc thermal driver
for adjusting the sampling mode of sensors, mobile (MT67xx) efuse
calibration support and support for the auxadc thermal sensors
of the MT6797 SoC.

Currently, the auxadc thermal driver classifies "versions" of
thermal sensors as V1 - V3. For MT67xx, a new "V1.5" version is
added with the mobile specific efuse calibration handling. Aside
from the differences in efuse layout, the hardware seems closer
to V1 than V2 / V3.

Though, I myself am not at all sure if "V1.5" is a real version
that is formally defined by MediaTek. I only named it V1.5
since it is mostly V1 with a close to V2 efuse layout.

In the future it may be worth getting rid of the whole "versions"
classification altogether. Instead, move each existing version's
behaviour into an explicit field in platform data, i.e.

        if (mt->conf->version != MTK_THERMAL_V1 &&
            mt->conf->version != MTK_THERMAL_V1_5)
                mtk_thermal_release_periodic_ts(mt, auxadc_base);

Would become

        if (mt->conf->release_periodic_ts)
                mtk_thermal_release_periodic_ts(mt, auxadc_base);

And the same would be done for efuse value extraction / raw_to_mcelsius,
that way, there would be no debate over which versions actually exist
and the driver would be able to support an arbitrary combination of
thermal characteristics for any platforms which are outliers from the
rest.

The associated device tree updates (adding the thermal controller
node) will be submitted in a later series that includes many fixups
for the existing MT6797 device tree.

This series has been tested on a 96boards Helio X20 development board.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
Ben Grisdale (2):
      thermal/drivers/mediatek: Add efuse calibration support for mobile SoCs
      thermal/drivers/mediatek: Add support for setting sampling mode per SoC

Roman Vivchar (2):
      dt-bindings: thermal: mediatek,thermal: Add MT6797
      thermal/drivers/mediatek: Add MT6797 support

 .../bindings/thermal/mediatek,thermal.yaml         |   1 +
 drivers/thermal/mediatek/auxadc_thermal.c          | 205 ++++++++++++++++++++-
 2 files changed, 202 insertions(+), 4 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-mt6797-thermal-support-b5dde780a7f8

Best regards,
--  
Ben Grisdale <bengris32@protonmail.ch>



