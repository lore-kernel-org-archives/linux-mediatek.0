Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728E3606C217
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yYrdZo5C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B78LHv/O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=t/yX8co7D90Z4UJDU/dspjj6O4ec+95b2UyGWb6aAS0=; b=yYrdZo5Cc/gqeo63xdw6vTXOJk
	5X6rVNkastEUi6kxbuznfkEBIYKpgYtNebNmvNRuqGBgbqILnUuVA6j8Nqp2zuPXafY5VwphcjhU3
	sfxBEtYo1Tx/hHVEvpN62fHBDVaF3xzd+cliBwIln/OR1s4LWa2Nx5PHnB6qQgeMaeuzRTNY8D0HZ
	tpGncUuDn5i+sUOY/+eSe09UUqDM/uf+ghDaopZ8TQoVX2DcqELGZ347CUTaGkg/EGGT7y6WSb0S7
	xrX0QboPUWihcleTX7XN9jEUSYUkbOxExb5ubc+wiZPR1QiJM/21WCeikHETvbG1ym0koEUTrELyb
	6LtTTa3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1T-00000004A8u-1yQd;
	Sun, 13 Dec 2026 08:33:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1G-000000049e6-27zi;
	Sun, 13 Dec 2026 08:33:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 38D3243284;
	Sun, 13 Dec 2026 08:33:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150802;
	b=R1DbcQku46iWC50tvZ4Acb/wYXNeGapuEiIuHHzqaAjn9k2GFme2XJfeXccUe620BbSn
	 k8QFRwc+ge4Ejsj3VouCHtbzs8c+m2CExqY+hw91ExmKZj2hm5OISfq6t/NuXNHdIMdn3
	 o6iwpVrDOJ2m7aF3nnGdluVk7/FvmWPX2+MJ26OiNGgp6JgWa8SZN5vl8LkS2/k2LPuQ9
	 ONAdqsZU5Ra7Ph3VxUX2vk52xtp5MJ4Z7rE2vJq11BiUkmW7woreeBnZB10yKdCQYQnPo
	 wtkr1xLKnPc4NlSBYkNkmH2ud/j5540mNnRJ03u+0nxcc4fjt1LrsZnu+6UY7kAsGig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150802;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t/yX8co7D90Z4UJDU/dspjj6O4ec+95b2UyGWb6aAS0=;
	b=mhi0kYh1T1oQtALy2MIM2zDdNZ2OwjzRzhiBlEOUZB2Lzs/oYDVqORvmzwu26zHtWT1N
	 Ix2LGNcxE6GoHGOcKUS5V/28MPK68L01WXq+ecTGO+NYBFR3j5grlRe61Ua+YuhYltV3I
	 j60YPvRxk4LuhAoa+XYfwHPrg1QhjQIJJdvnhi63sVUIJTgtFccpejdwzeEASVbufLdKi
	 d2A+kJyQQnRAU54J3NHlP/txLzFJuP+AHX/i16nbd/A22SOBNVJgeT0h61gdiWvsMM73n
	 rtEyB5IRkClL9KgkFo5Cs4sRU/HsgItGomufbfiNN7Ap80nyP23Fyi0w34Bt9XPkwKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3B081F01568;
	Sun, 13 Dec 2026 08:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150802;
	bh=t/yX8co7D90Z4UJDU/dspjj6O4ec+95b2UyGWb6aAS0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=B78LHv/ODV8hDOFYXFZJNv9xhaKXaltqgXgcNWP0nQizRFkoeqv6pVLJ61K1EzBIv
	 lhbSR/mByPF3QSjYDWZRfemFl90ugq7Pnrpmvv+83zWZ8ZeQcnGrvSEfVP+ThLEkMI
	 IYdY2I6Z5I/ztGvgydLw/SmjnAHFSZY/Rz6J/G965S6l/DbMI6Yk76lZrpYouvSSB/
	 IdN6j+9T+vXpN6wbdSeZYhDIcd3SRW8U30PlFAIz1UZwXdqp7uma6QJ19XDnwglhu2
	 OFyqwYsohVzhXy8N27hrMbvJr3lcqfmDVVZCnxXEBvgS8zvc4fMWPc2satW5fVgU+Y
	 Wkpg3z2hZmo3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3244253245;
	Sun, 13 Dec 2026 08:33:21 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:21 +0530
Subject: [PATCH] dt-bindings: serial: mediatek,uart: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-uart-v1-1-4e1f24dd7992@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3USQct3SxKISXYPEtJQkIzOLVNNkcyWghoKi1LTMCrBh0bEQfnF
 pUlZqcgnIBKXaWgAn/5YPbgAAAA==
X-Change-ID: 20261213-aries-uart-0afdb268e5c7
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150800; l=1036;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=MOfC8KveaTyv/zR2OwvlI5VcuOYP/uscY5bbrFUEKqA=;
 b=WGlJnlXaCa5icyfB6ZSImJ+3KEnw8vFeZWEigH1FmixHxDY7W1Mi3YdPYafT4FeBenwy/oywt
 KlKUAx8QVjhDE/xNsxjZpvNkI3CoIDVLteNocrZ7VtH7IY1q9mIoftj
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

The MT6983 (Dimensity 9000) UARTs are compatible with the MT6577 ones.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..e3596af697fe 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6893-uart
+              - mediatek,mt6983-uart
               - mediatek,mt7622-uart
               - mediatek,mt7623-uart
               - mediatek,mt7629-uart

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-uart-0afdb268e5c7

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



