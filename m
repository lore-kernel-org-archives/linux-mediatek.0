Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C081606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Da6XJSo2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvU73xdH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JMCSWkP9U+/6u+us6LI6IBhMDciEWW3zuw8WiRacBk0=; b=Da6XJSo2q8ch+8rwF1FQP4Pcr0
	MRo/MgUqDbo4RE1ar7UP9LaFqJd9Pdb5C8kx9GZJK3uJbAFuHwwLvXvaW4c/kGJQMQWN/1hJmu4wm
	iuIdqqrnr+QCdodU8sJteCCR7aZd5tWOxatNpttG5SrospOqQKUaYOA9Wlj9g1OQhXU6+mpsY7v5t
	oQhW+BSmX+/3TTEIGimcgEHNsRaMeaFYd2aXhyF7/T14NJ/s8OnsI1FbohDwUKIGkw9tNkE55Qq2X
	W6GYptZna3iHLJEZeNtBbjFj2NSpSueRbFIW8kIR7de06+klZ3vkwJg5g/TQ01ZRxuUg8PorNjEfL
	L1wjeqHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmma-00000005LTz-3zQ5;
	Sun, 13 Dec 2026 16:50:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmV-00000005LO5-0eRi;
	Sun, 13 Dec 2026 16:50:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 68ADF61D67;
	Sun, 13 Dec 2026 16:50:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180638;
	b=onylIqw+wX/dcFQ0ccevKufkEKQAI1fuqiCvzhC7V41UNQ44PBRGlC2oQqCoQAQw4e/D
	 MWQ0pgOOqrL/332u/FEmIdVh/WebD1HvKlDBkKj1KH9pcGhu4LX9VV51tTa2lWw98lnYr
	 XYtqpnaLwc0wQR5a++IyWvg5F7VrVWLKRcQ1IcEnvSzVUQnWq+HSL6/sjGA2SUT2jX+Co
	 OHI6qtZN+08CGLu+gzMSP1CEsxX7l1rJwlF6Wqu6r1bwrDB7VcqrPb9efZDqSwi9gtwBz
	 HILzFMSPRrdgD1fBRpu2CyQq9GXNsEhYqOYpLpRU50Eu+Mkgx3M3D3X9rsCYcVvEb/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JMCSWkP9U+/6u+us6LI6IBhMDciEWW3zuw8WiRacBk0=;
	b=F5LbqKw5DaYig59AgyU9LQ1nve//LJy2InyKgLuxn0VoK6JqGSgrKb5LdDAzTa7U7MmC
	 o+zufdz1NDVO85+pOqCc+vwI9Dp8YiyOedJdZlAbHUUcey0PB63E1iuyttPdP+72peFZ+
	 ceAWqRwkAS70keSmHcsz7BXVKRtMQhLytakpN6mQIuYSWgCzUw05MT2yVinrBWnl0f00Q
	 Jq7vW5R80xEXmYBfGCs7dNt/RWHCsmYYoi06hFKfyaSKjbmRw5EGkJ52E4VHAwbAJEqwY
	 jKyxaf/7djTaMYIysnnZUHcOb/9IdMSm45IXM6lyXkwjdUlA5ZmZC0rYNQHRHiT5EKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B0C71F01562;
	Sun, 13 Dec 2026 16:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180638;
	bh=JMCSWkP9U+/6u+us6LI6IBhMDciEWW3zuw8WiRacBk0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AvU73xdHeD5aBKJthfTH8yPImqskgIq5bGQNFOSTKXvm/fNiAmAyWEWRQyFM9Rqin
	 eQ9D3FHafH4YdF3hfb8GmcDJBvTEGURHqauFwkrK1cBl1EiJcPWgTXohrIo+lAwRPK
	 fR1yuCxZQJrJd0SMC/GRPDTt4g5TJbiFJtjIPDYO/9iLDkv4ypC+XUkhHWl03I21oP
	 ko8OpdPjxvsH126s4c28RqL5LGCmt85i7yTNLE+tnuzpTV+rp19T6WY5h5SVPX4mnh
	 4+DmNXUQG9If3p3DaL+RhoeTLIHv6KNajdyeEfQvWefieDbqOZdVCsddfBhhIHVmyc
	 OVBrZFPZT5ZZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D12653576;
	Sun, 13 Dec 2026 16:50:37 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:37 +0530
Subject: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6DIBAFf8XsuTQuWEJ66n80HpAuhSYVBTU1h
 n+v2HOPk8ybt0Gi6CnBtdog0uKTD/0O/FSBcbp/EvOPnYHXXCJHwXTRmRlmG2lkVire6eYiFBr
 YN0Mk6z9H797+OM3di8xUIsVwPk0hrsfhgsX7116QIRM1WtmgUlLo26pdCGcT3tDmnL+V1r2Kv
 AAAAA==
X-Change-ID: 20261213-aries-cpufreq-f682ba45381c
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hector Yuan <hector.yuan@mediatek.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180636; l=2321;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=cHCTpLiHDK3fTzWxCiHvYUDWs84Q/cploEMEvbY/Voc=;
 b=UM9p58yoYRp63YDfZyecURFp57F5imRK6Mv2TJjacyQCizjZJ3vIDkVP90Z3c8NkAliLZez9I
 zmS1f62VjfbAWN+Jk8YLhC+60Vv4O/wsvciWN7RYuk1utxx9bhCv72h
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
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

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
Cortex-A710 and Cortex-X2, each with its own frequency domain and its
own register range in the CPUFREQ hardware.

Add a compatible for it, with the generic one as fallback, and allow it
three register ranges. The other SoCs keep at most two.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
I used an LLM-based coding assistant to help write and split this
patch. I reviewed every change and tested it on the OnePlus Pad.
---
Changes in v2:
- Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
  and allow the third performance domain for it only, instead of for all
  SoCs (Sashiko, Zhongqiu).
- Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
---
 .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
index d0aecde2b89b..f595584be369 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
@@ -16,11 +16,15 @@ description:
 
 properties:
   compatible:
-    const: mediatek,cpufreq-hw
+    oneOf:
+      - const: mediatek,cpufreq-hw
+      - items:
+          - const: mediatek,mt6983-cpufreq-hw
+          - const: mediatek,cpufreq-hw
 
   reg:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
     description:
       Addresses and sizes for the memory of the HW bases in
       each frequency domain. Each entry corresponds to
@@ -38,6 +42,21 @@ required:
   - reg
   - "#performance-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt6983-cpufreq-hw
+    then:
+      properties:
+        reg:
+          minItems: 3
+    else:
+      properties:
+        reg:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-cpufreq-f682ba45381c

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



