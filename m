Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93AE606A32F
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 01:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dzJXsG6U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmhLyUfz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MHDKI/XgS/pZ9U6kkYj2QJwnwc1p0BBIwO72TtXES4M=; b=dzJXsG6ULTNCQBMyKqJI5DSvMa
	aqizoQlQHjZ5LSZtlOvj3HyWb3PGVNfpFeC0jDsjZ/Av+pQFtouk+D5coLMYv0BbbUu0XlAmQaiaY
	5qx4j7C3zF3vap9z18X6HtqDI1UOgH2XNr1ywnaeTRUk4CwJ3rbT5itDITaYA1YcSrqzCZmKqhqvd
	E0u5i0nveO8mRsDRsvfNiYFr3cYZooQrhQZzibEJLxS44x6MNKjMf3QwB9yKWpBP8od3SzMky5aGa
	yA7PaY0FpxFTpaWK2lyN4IdyPGVILuniXjWW0Fdbp2RpDLcg8kBkQ9QsmxUD0Hl7tZnDYCbpXcaOf
	FrJSI1yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZeuB-00000001sly-21wj;
	Sat, 05 Dec 2026 01:49:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZeu2-00000001sjg-0mFn;
	Sat, 05 Dec 2026 01:49:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D4AA61407;
	Sat,  5 Dec 2026 01:49:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796435369;
	b=ISh/8Zj0RfWo+AeKzSMif5M93EuLir5N6s4KTLq2rsoS6pz0snvl4if1/mwOB5N49CWK
	 vEI3b8AtHxSSuYDph5dulMkxeYZQpz5ZBqayucUQGS8rvDbvuwUmCkQtINAzTnDVK2+G0
	 /U0fHYc5xbg5a2hvE625sC6D/U3KCGiGmNvySEoRhChNKEdy3Wwa62DiNmH4BshJ6I4Go
	 KiYs+b8HxZxcEOginKY28drDMVd4w41XhZi24YxgarzdrA7J6Oi0r9DsVQ3ml3rjiin7z
	 rUnbfKpaHeJMd5XX+4UpOokDeK6wqRHBIgdtx5OyP+gipTZaR7clrKlnYJLjHboMqAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796435369;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MHDKI/XgS/pZ9U6kkYj2QJwnwc1p0BBIwO72TtXES4M=;
	b=nMh4HINwx/bQxuzzv7nCs4YJLAu5TZ+CenC875JISmw2YAUVPVMqu2OS6e2FGgCMiqhl
	 wGp0nUupRaI+jhahww0NKYyDPAAQgTpcacM8pxqiGKm2Ya28Di5ou+pmP2u0q2TxgKbR+
	 RCUQwIKMYQWgrTBr2uvI5Q8vO2XP068GU4osyl9IVxO0NxYe95f/cS+uKugtTdKg3yB4C
	 jMDK8euMQmOL2gq5O8gQ/DsUSLLeP7+JrTlQMrlDxCqzr475qDiYr3WUxt8we2iJr7mgC
	 22U6UEYZox8A3CdIODiF1m6UfKH/W2kMC1ED9AyDXKFhuXbG28mS512+C7Na07dtP8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25D2B1F00A06;
	Sat,  5 Dec 2026 01:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796435368;
	bh=MHDKI/XgS/pZ9U6kkYj2QJwnwc1p0BBIwO72TtXES4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=KmhLyUfzs6jL/sQGm25XASZz8y4oPo38sEo8DwrDr92a1s2TrXTX2yspHrUVhGb4O
	 cKhQjmV1ljfbpcW+JBewq3JaRFOitOQJz7BFYyA3YblKf8pqc3eY4LAO3BzCbiWxex
	 9YYXnfrycgVhYylXXMOlxdthHVF+f85uvTloc8WA6KjUmemDg3R/oZpMSjNt6Pl1zM
	 CupWbNl8Fy6rdkc576eivsJO/7m11v8oW4p6EwtNJUetuMT5jF18Uwr0OonP8PWeYL
	 ymMdRVBidp22wnRJpf2XapTld9a38zcHm/pX/Zvn3HPX6GTKXHCdmP3Hev1B9z1cOc
	 Q89pC8Z0ak99w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A761650116;
	Sat,  5 Dec 2026 01:49:27 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible
 for MT6789
Date: Sat, 05 Dec 2026 01:49:27 +0000
Message-Id: <20261205014926.58916-2-iasnezhkov@gmail.com>
In-Reply-To: <20261205014926.58916-1-iasnezhkov@gmail.com>
References: <20261205014926.58916-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796435366; l=1081;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=mzZuQKgopXb9XWY7CfUrLZ0m/v+qKvyLpzeS71cpaLo=;
 b=U76Gxzc2uJotkJc4gBMO5BhNjXJaPMK05ounbs25oHsB3SNuBIWlYoVYQSQvAwh3Yg4Nbl8Jb
 Drz6IyorpZQCrjQGABdBaLMdXfmO9kvjOhk91t00Pz1oRiE+nUvUZva
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: iasnezhkov@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arseniy Velikanov <me@adomerle.pw>

Add a compatible for the PMIC Wrapper found on the MT6789 SoC.

Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Roman Vivchar <rva333@protonmail.com>
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes since v5:
- None.

 .../devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml         | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml b/Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml
index 6546eed..e85e221 100644
--- a/Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml
+++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml
@@ -34,6 +34,7 @@ properties:
               - mediatek,mt6572-pwrap
               - mediatek,mt6765-pwrap
               - mediatek,mt6779-pwrap
+              - mediatek,mt6789-pwrap
               - mediatek,mt6795-pwrap
               - mediatek,mt6797-pwrap
               - mediatek,mt6873-pwrap
-- 
2.54.0 (Apple Git-157)



