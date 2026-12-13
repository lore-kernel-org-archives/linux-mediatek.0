Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A2E606A32F
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X9G2UMv5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb4W2GU9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=85PYoDoVNQsCxeT7m+p6KLcgw4ueUOvtKud1Kz1YfN8=; b=X9G2UMv5/sw+DFzfeDv0zngOWo
	1GTYuB2V5nZDYJKvLFhAiyY8ZGl/eQbkMWXzX/nxr5BrXB2rwPyzdVkNbSd45aOo22bIJOh48sppa
	FyI3iNu1lyGcX86whRCzJ88ZdGTzTsgvkNDWb1XrwAZFUFbGwY89AJHpjPfh9i77P248Cx8ISRuuM
	Jr9XXaeP2SB4IPSCWlcwquFXxina8ee6rT9ceXzUiOmcPNHDrpxwB+NRTET3KAcuIyD6UqzEMx3JI
	s4rotteuOdB42k8VoGkJRpopHFasaZ6jiHl707gu+FRYpJK/7wfAPpqFnOjT2d2K5u0OaRb/X7Yae
	xZfyUxAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf4x-00000004FNK-3zBo;
	Sun, 13 Dec 2026 08:37:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf29-00000004B86-1UWJ;
	Sun, 13 Dec 2026 08:34:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3CEF6132B;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150856;
	b=1nVwOIl6ABvDFGY067i9SsXvxFeRCw0NHPUoiT2D5R6O9pvJoxJ27tnHvyOFshef8y8q
	 eKu8HfrrAVzYLcsOuDHKiezdsFuhUCfwZ46RsGYTWFO9nCQjtOv0wQTqGl8sk5sA2Dizg
	 4gta+/mU5uGsfiulIfNfNvmKeq44x9vrHIz6pXWNDZhWJudeEVMyD25u1IKxOqNu18NzK
	 eQiBK+Ri1ttWUta3lJVqSERTvNsIkdUOql64Lp/RJ1eR6DmdHIz7WGDeYTPfcIwUz9tvE
	 xILNkw9caP0x0ltE8959QFoKpia/eOOhDJsVWCIlqKfC6iv8mDJMoATRKUkf04WVv6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150856;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=85PYoDoVNQsCxeT7m+p6KLcgw4ueUOvtKud1Kz1YfN8=;
	b=KnzWciQRW/qpJbDHzroMLgivRjirAlEYtxLlf0hAFTldCSoX0ue+S4rsKJU+hy5ANjCN
	 +Pmr5x7IlrhDw5HhvsnYqG1iNw4HgyVHazw8cyxZMf720FqLDno5n6cMRwqYUZlVzr8rR
	 v8zQgWrjh9172u7P8FD44QC5MmWLHvsDX9ApXlYLB2QagBH6ar3AIC9Y6bamHPvEsU/GG
	 BbMm4bKQAMq8vckf8AED9WlonyQF2H/xoVHeFKOE+jMNmLkRnt70M98cQKESW6kJeAJqR
	 y3+J3tiLq5FHSDpdcWLdTW+6xhhn2lrhzR7z7XzOtzeHlIdE7x1866PImkD+9m3bg3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0226F1F01565;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150856;
	bh=85PYoDoVNQsCxeT7m+p6KLcgw4ueUOvtKud1Kz1YfN8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nb4W2GU96uADxNR7G5Knk5QgSeCmF+tjR6h0dD8SFBeqD3vkiVHg4A9wRFswHYXvf
	 E5ScFWefvOs2j+xJpA1RSMTfByA1OZuF05VryFuLHknkTOVfxLnEz5HsZGijxSf0T7
	 IkNmc2Uy8RPnZriaxmaCrVZzEsCIWE6WJQSAuNuEcXxWgOqFYhNjNfhExFAiSlLeb+
	 kmuAGn+oeQdwpmPhutxadLbAR9YQOL8deQvRppFB3i/3PvHJ+nfpsHJKoal2ngUH+x
	 /OCzzxYlVKNBQnVNLwvDdFOo4O8Bb9V9Nj4TX5s3JqylYLbyoTfCsa5uut+j6sx7Zl
	 v3b83bCzkhLxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8342353317;
	Sun, 13 Dec 2026 08:34:15 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/4] rtc: mt6397: Add the MT6685 RTC
Date: Sun, 13 Dec 2026 14:04:14 +0530
Message-Id: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqAIBBA4avIrBMa+4OuEi1Mp5oWFWoRSHfPa
 vnB40Xw5Jg8tCKCo5M9b2sCZgLMrNeJJNtkULmqUWEh9ZtLF4y0la3HAkssmwpSvzsa+fpeXf/
 bH8NCJrwDuO8H7E+Gjm0AAAA=
X-Change-ID: 20261213-aries-rtc-d5d6f3141475
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Eddie Huang <eddie.huang@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Lee Jones <lee@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150854; l=1471;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=lDRydE0C4KJbnacHsq2p3QVCcZKaWkX2Dv9Lg2NvJnM=;
 b=csnHvrEumcUzs8oTM9UlKYS91S2drxV7o1lS5QxjpWjC5LNloYFm+Vtmsusy5p+XZXs1I51wJ
 cX/L45RzKojAeMUCDOhvFaWDbuBhiW434+gEDagIwqXesMYrE9EwO6o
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

Add the RTC of the MediaTek MT6685 SPMI PMIC, found on MT6983 boards such
as the OnePlus Pad: battery backed bytes behind key sequences, a year
counter starting in 1968, two alarm quirks, and 16 bit registers over an
8 bit SPMI regmap.

The MT6685 is a child of the MediaTek SPMI PMIC MFD, which isn't merged
yet (AngeloGioacchino Del Regno's series, v12). These patches build and
apply on their own; the RTC probes once the MFD and its MT6685 variant
are in.

Tested on the OnePlus Pad: time keeping across reboots and RTC alarm
wakeup from s2idle.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (4):
      dt-bindings: rtc: Add MediaTek MT6685 RTC
      rtc: mt6397: Allow other spare bytes
      rtc: mt6397: Add a year offset and alarm quirks
      rtc: mt6397: Add MT6685

 .../bindings/rtc/mediatek,mt6685-rtc.yaml          |  35 +++
 drivers/rtc/Kconfig                                |   2 +-
 drivers/rtc/rtc-mt6397.c                           | 303 +++++++++++++++++----
 include/linux/mfd/mt6397/rtc.h                     |  27 ++
 4 files changed, 314 insertions(+), 53 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-rtc-d5d6f3141475

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



