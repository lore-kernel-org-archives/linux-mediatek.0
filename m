Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA02606F3B9
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1YMntD7C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEPuz2nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=; b=1YMntD7Co3TnSBfo4N2/CDXTD9
	D+iwerKIUdVJrtv9PGcJK1Rzo+8fEH6FVRFzxbWIqeRrV1UzdGJigmTOZGNhAkv5n8yWg3c+ar31R
	pdpFqDqineWPpPPpKnm8ACNUZcalCm6bYB5COivnXUkWYVsVWko+m2ky4MjBlRn3XIkYhUvTQRZvC
	XOwVu6hFo9C4IZ7Wh1M7KMjn6MS+kaFpaCrqMMR4pzQRpb0xMb0djt0wqur3u3UfcqQeqIvn9nmNk
	fszkhmHtiZMnDGxq49Etx8OzX5aVonoY1UwX48j4f05Ei2WytnRGP7M9vi/q0KV00vW2F60ifWQX1
	AyVQGLMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmn2-00000005MKp-0qWv;
	Sun, 13 Dec 2026 16:51:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmg-00000005LaY-1zWK;
	Sun, 13 Dec 2026 16:50:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E8AA44DE9;
	Sun, 13 Dec 2026 16:50:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180650;
	b=Y2QK9JkYQ1JD6u30O4b/yRnOqewZZT6MaB1HHhlOJ5cmVD0YvY1rluwgV7F/p3E5Uqvg
	 OjQUUuQ+XacCnnnrYe5q8NYv3r4rwJrMuO90C90Uxy/YjM1QvqJ/L/eLoSzpXFdbNQcYM
	 3h1IxaBi7ttYE2HIutsQQILV0HFj+iuwHiuiTYrOLtJ+Cxl60VWJhnVdf7svY30eEcH8t
	 V1NsBY9u7msBfCgHIHDFcc96D4ACUICIMYyKw/SCuJS/5itwn146kZDVuxeqHKRESXmcO
	 0+mMbnW+GM8AK2HY/oexSzOw98O/L1waCDL9YezEgPoWXTXUYtcpTtJ+spTt511hZhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=;
	b=qq22dbjxslYr0OUeMNcH1IdAs5vb0FthxtSFukEb8FlZEeAg2F/jmWhWMDY65+oeuLEX
	 9m22Hm7KX8ArK1MkUJ1IB2bBRSoSteUR62BIoVFcxDbUukn0OcORH5vTt8kyT46RA1AJ+
	 PrXe+77agsYML/WYAORRaKNgYAoBJFbvNh7ig4pWcwY6LoFuQzkFaemNK/XQ4ecBOOs49
	 4o3gNgZuw8wY0coyYebFREXkYAAwcrnk4kU5CrJTaCcmGv5JOwkqCudBQiW6CWiM5yyib
	 OS4yKLCsCuLqaNbvGV98FC3UmBftWJz7vVklrnJ5ZMAl+EKyrrnG3fsFjmdmZ6BaL3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F0E91F0156A;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180650;
	bh=n1kFBAfgQLsaQrzZ0LmuKCBImQFs7dU+mBUzDAsdYKY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LEPuz2nu7xPs+X8W6zgalGNeBjhy2KQSLkARp3ZMsDQzL6alFwLQfwhi08+sj1A32
	 t+1s76GSK7Ha4aeIWlW+qZHYKcfQetnWM6rTvk0D690VJCKyF/5q9i4EZFCNreTGTD
	 IftY6QMpJ29ghw8BFW6FEq3asUe71SGRmSWXlAo00Ii6GVNgmf5BJsX3rgKg6NE381
	 w5X4rlxcSMBsd3mhvQ0vaF53oi/lLTMEBqK+fzQPhhlwfLXbI4P68xJ9i6N/SaI1mh
	 vfWaLoclFyWzNELuIWUIW9FgETKOqe+guA9Rh0eX6MZVljZQUZVEu1Ce0GzKyhGJRC
	 eA6pYHm25X2rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1D38535AC;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:48 +0530
Subject: [PATCH v2 2/5] dt-bindings: phy: mediatek,xsphy: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-usb-v2-2-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
In-Reply-To: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180646; l=822;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=F07pn1WX6C1pQklAcjElvajxdvjdxD1cY9tJdHpc9LU=;
 b=jkGSycyh2+B9SK5qcuPy1ngb/Omq4bBrKd8UDIj8+B0hjBebFzjsvTDJA0PjKfGVd13NPTZG0
 q7U9b61PwxMBKlWwttErv2qFkRnnkB+xKX1cEg9WpGEtHvIlm7DHIRh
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

Add the compatible of the MT6983 (Dimensity 9000) XS-PHY, which uses the
generic mediatek,xsphy fallback.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
index c00115edf7ab..439015c4e854 100644
--- a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
+++ b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
@@ -49,6 +49,7 @@ properties:
       - enum:
           - mediatek,mt3611-xsphy
           - mediatek,mt3612-xsphy
+          - mediatek,mt6983-xsphy
           - mediatek,mt7988-xsphy
       - const: mediatek,xsphy
 

-- 
2.56.1



