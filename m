Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8656A606A69C
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 19:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lqM/ECX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZuDAubEbLkdRWME5iwxlpIZNh+M0GMDh5U8WE9v6zx8=; b=lqM/ECX7Ju+XKk
	PoyFcb/6SePejj76os6Xqf/EAlInpXubQYHt4J7kL590TvhvVttg7EdoHNZ4dQqWXTipuEXVNiwij
	6FfnOeP+smXMjCbnrTC+c4ERZGfLxHwzsi7cQ5ltAPFU8fZ7h0pBTN9tF96XFJRXXJBYlrTxS+ItJ
	YVLqhju+R2F6uD05ZbdsTIX+rmXNuJZTUpVDbBdXJ8KXkLamq15KnrePk2FEunJsTJDrxZPOYYl42
	P+zqbkcVdYYm//giJHDRQyziobyRhMe5HbWqrbFF4r1WXo8UTtzBBTGGW41ndX+gmsmON1NpwA4tN
	IbvM3W77mAe2bGV6bibg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ8N-00000001JwI-00M9;
	Fri, 04 Dec 2026 19:39:56 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ7h-00000001Jky-1k13
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 19:39:25 +0000
Received: from [2a04:4540:1400:b6fc:7b90:6b35:724f:c910] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZZ7Y-00Cjpq-1K;
	Fri, 04 Dec 2026 20:39:04 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	mfd@lists.linux.dev,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH v2 1/3] dt-bindings: mfd: airoha: add #pwm-cells to AN7589 gpio-sysctl
Date: Fri,  4 Dec 2026 20:38:55 +0100
Message-Id: <20261204193857.3801624-2-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204193857.3801624-1-john@phrozen.org>
References: <20261204193857.3801624-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_113914_508321_AA1E7573 
X-CRM114-Status: UNSURE (   8.92  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AN7589 PWM controller sits in the GPIO system controller. It has
no resources of its own, so it gets no child node. The system
controller node is the PWM provider.

Signed-off-by: John Crispin <john@phrozen.org>
---
Changes in v2:
- None.

 .../devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml  | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml b/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
index 0785b61bdda3..476f7241bb1b 100644
--- a/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
+++ b/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
@@ -11,7 +11,7 @@ maintainers:
 
 description:
   Airoha AN7589 SoC GPIO system controller which provides a register map
-  for controlling the GPIO and pins of the SoC.
+  for controlling the GPIO, pins and PWM of the SoC.
 
 properties:
   compatible:
@@ -29,6 +29,9 @@ properties:
     description:
       Child node definition for AN7589 Pin controller
 
+  "#pwm-cells":
+    const: 3
+
 required:
   - compatible
   - reg
@@ -42,6 +45,7 @@ examples:
     system-controller@1fbf0200 {
       compatible = "airoha,an7589-gpio-sysctl", "syscon", "simple-mfd";
       reg = <0x1fbf0200 0x100>;
+      #pwm-cells = <3>;
 
       pinctrl {
         compatible = "airoha,an7589-pinctrl";
-- 
2.34.1


