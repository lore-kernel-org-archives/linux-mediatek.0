Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DB5606A686
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 23:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ASaP4kkd;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=F99OfDYw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=; b=ASaP4kkdhiZ0yYHujkvp043d1m
	GisxghSYnAn8LChP0P688WZ8aDQlZ7MFKEUfvroWccHBNTV1jB6DPaDBLodPODZK11+Mdt53+F+Xq
	cNVlDw8dszfVRShGkZ88M9Z/4UpLtAr1UpmbDTmegT8GNbc/uJ+QBWe2opLMvlA8KzPIMZMfTGZ68
	pudkFjnSh3+2V0hIXM9oAB+265/6h3rXiIUv7jaMZ1NBS1hGou2/wf4F0bRWt9HpMnsMd9DXGr+Vk
	N2rale0TY9WDTywi7uGpRmrLqYObWmWY7eDJVNsTUGWmAxRdtkQl4Fqv8w4d1JnEmNwrha18VQW7e
	NTgoNesA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKxM-00000000jhI-117f;
	Thu, 17 Dec 2026 23:32:16 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKxH-00000000jf3-3NL3
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 23:32:15 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso654392f8f.2
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 15:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550330; x=1798155130; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=;
        b=F99OfDYwUxSUI5GVcEFnI9gmKx1oM2Q4L/Wn2KhoigpOvqXklo6FOpqcx66E/sPG5D
         VDmpBQZMQ043Hb26c+52SAp01DAsw+jNHTFPGLnPMk7JqelTNSksxNc0PAcZHwT4Kpbg
         68ummU+c+onZkLNCt5HMhz/bd71c/FCcdMiUVRXVRsGDaupgJEhvzKqOiGQ1fb9vlLvZ
         BaWLzMU76vpuFKSQbF5lECEjfyiCYwcf5XL06P2Zt2fGsgk93/LU8stdrHLSWckqgKIB
         w4MZkCoQNUJRRMPn8VxT+QXBgrsjjwo+EudFjtIuyfchG8WVzxe8GqJiIsXPbUd/Kw2+
         7dXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550330; x=1798155130;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=;
        b=kWceJetpKGoFt8Fw2gOdyQ+iIx/aBfoIljEfdAGodX498KzLMt3kyI/picruFe6xkl
         NyQVjHzeZzptp3yXK4SCXnYcpgSEtHKPE5m42+y6h3Ue3mY6MB5c7A1fB5GFYkmhQIST
         FPVGCGBgYwBuqQl2MpyuLtryrviV08t6shKfcxnqDDz2tfpug8LZckbcy8YmuJb655hm
         ygvgeITOg1RlQSLedwIErbuwHkDluvKPNlAF1ptKlGJd1IASt7tFaNblfOyoP8rasTwg
         HTpBdiv2SnxpVAsWUdACv9VPKdfAFd9xptZBLMHbV9OF7s9Ha5S0smuEqSivpCrZROau
         JwHA==
X-Forwarded-Encrypted: i=1; AL+hErGWIVsKrndvxkTv6r8hB1jXwnfGHvRC5DkDPDPTxekwLXnepgsQzyxkDivCiWIqlPi5nwcOQpSufo2RidwBkA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFDI36XeV/3mi+b08Sj7T6ttnR+H81xvUbJSn1+z9aPDWco/9sM
	E/odTmTZO0k6WXy1rSz3vcEb5iVXmQHEClg3SqSVkEVdT5Af0HvtK5Laug35MgFTu+s=
X-Gm-Gg: AZFdTZc9N+gtEK3xVXRCVPTzU2ciJMiEBQTLjiUDwE681plkk0l4Ua/7kAYOywrjsCv
	DJ+1ENOKiz9lflwYSAz39HyJatZXi1jygOSrhwtvExKGx6qA8kROz2K6WDcgl03vFzBDWQahLkV
	SG3HOEPtXMpdSrTHXfaB3/G8rqigLF578/mE+MxAmBW752NdTuBN7O9KBiQap9uGSLKwXfU1O5O
	ffk+LQjsutt7vU41LOho17zUiHLU730Z47p4GHGU2Oe1oY4DtDToVZRqC/JF8PYO622P3Vv6QZf
	d4i+C8YbjM/VH2QzaYJ/YFRv7M/2kPuMRkKSYnlrWCk5scDQHkyA/F9cAkFn1U2UiFWfzpamgK+
	7JEuTGmD2NoQFxNtI92/OYueweAYLQ0/x5JNUk0S63J+zKCBVwYYeq75wfC/1zhVqQ55+6F/iEe
	+N6hgPxz1D3i8qcfQ9oQ8iUO6bTmI11IBKOjqMtWr2lu8AqI9FxFWccQcNO2m9Ndo1Qj9qtv9BL
	6be61l6bRp17GOK/2fx/D1dqCnOAZem8Zcuyhmnn4slsKROCi26kt+oBkO4PgxRQeIDn75kZhZp
	M1y8kJBymEYINpFXDpUeCnVVhHiyxmKYnBF/9zM041CsOJME65bE/xjNEq4HwinYGdwLC0HAmSD
	onA==
X-Received: by 2002:a05:600c:828f:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bda234fd19mr34363255e9.6.1797550329903;
        Thu, 17 Dec 2026 15:32:09 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:08 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH v2 0/2] Add MediaTek MT8196 SMMU wrapper interrupt
 controller
Date: Thu, 17 Dec 2026 23:31:57 +0000
Message-Id: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAO1wJGsC/32PzY7CIBSFX6VhLYYLLS2u5j0mLvi5jEzEVqBVY
 /ruYp31LL/k3O+c+yQZU8BMDs2TJFxCDuOlAt81xJ705QdpcJUJZ1wCQE9jGUBJmmOc6S3pacJ
 EB8dZC56j7Cypl1NCH+6b9fv44TybX7TlrfpLJLzOta58YsTojNSOMYZyaDoGIGUPaFuhehQOr
 JVGsU4pI7j2drDcoRDkbT+FXMb02F5YYJP9u3YByijnyrPWKS+V+DL6cQ4m4b72k+O6ri+SUuM
 YFwEAAA==
X-Change-ID: 20261117-mt8196-smmu-wrapper-8d2041f2e65c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_153211_874680_E2EC08B6 
X-CRM114-Status: GOOD (  10.95  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On MT8196, the multimedia SMMUv3 comes with a MediaTek wrapper that
merges its interrupts into one GIC line, which stays asserted until
each of them is acknowledged in the wrapper.

This series describes the wrapper as an interrupt controller next to the
SMMU node and adds its driver. System suspend is not handled: the
wrapper and the SMMU lose their configuration if their power domain is
turned off. This is to be revisited once arm-smmu-v3 supports runtime
and system sleep [1].

[1] https://lore.kernel.org/all/20260929034510.2023173-1-praan@google.com/

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
Changes in v2:
- Rebase on tip irq/drivers.
- Binding: add Rob's Reviewed-by.
- Driver: move the Kconfig entry next to MTK_IRQ and use
  guard_chained_irq() in the chained handler.
- Driver: add irq_mask() and irq_unmask() with the IRQ_DIS register of
  the wrapper, and mask every source at probe.
- Drop the MAINTAINERS entry.
- Link to v1: https://patch.msgid.link/20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com

To: Thomas Gleixner <tglx@kernel.org>
To: Radu Rendec <radu@rendec.net>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org

---
Alexandre Mergnat (2):
      dt-bindings: interrupt-controller: Add MT8196 SMMU wrapper
      irqchip: Add MediaTek SMMU wrapper driver

 .../mediatek,mt8196-smmu-wp.yaml                   |  70 +++++++++
 drivers/irqchip/Kconfig                            |  11 ++
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-mtk-smmu-wp.c                  | 175 +++++++++++++++++++++
 4 files changed, 257 insertions(+)
---
base-commit: 50116671ec4397e3d1cc6b90599b32afc8c2de33
change-id: 20261117-mt8196-smmu-wrapper-8d2041f2e65c

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>


