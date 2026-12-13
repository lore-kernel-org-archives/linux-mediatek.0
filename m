Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C7F606B30A
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AjhAfuDt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThhEKdWM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lW3PJAaS2M6ym2geGEZxZoF64AgrNBTRw5dxhJy94Yo=; b=AjhAfuDtt8Zjm98P0f4hE5Cc5U
	VmnGPKcgls6EVA+BxhghKcwUpcQ6KSLIj5qL89P/kg/3T1ByXn0j7f5twiLfLusc/H3iE1CIyW2Uj
	4rwJNL+PInnfseZisZ4/1KTESqqFkRVZj1IAnr8vQEn9QQ+G7Ekej4Kob8wOos4oVWZnQnceEKb6s
	dhvqt+IiEZ5jqLS6Iimep5jiRYUBPLwNpq1nMzx5zLwwiQtbmaTpoxGsUDasPDSWmVf073n4CMKK0
	85M1VjXGa0kVdwbBmoT4sIVWnD7PLXb8A91uuxMmIcwDbejldXdaSOwinD8wagTComNoj3xKp1M8p
	NZ19ZSIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2r-00000004CLc-24gn;
	Sun, 13 Dec 2026 08:35:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1g-00000004AXD-0AvD;
	Sun, 13 Dec 2026 08:33:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F7D2612B6;
	Sun, 13 Dec 2026 08:33:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150827;
	b=E0NXPHOHv+LO/5iOnBzLG5HSn7fSNe47np2hheW8I6RHVG9RqxJGRRYoEZ+8O1QfWcsM
	 nA1lZ1/RsduqkKV0PGVav6b67KtYfsr+7RTg4vdBzszJUSb5DlRtm2lkrzgRZ07Mbj/Vf
	 qH7dYMwAkRKHbA1x/u9GTNDTX9sURJNOnDUjFHxu6RR+kVcK2Yh4tJ4bW1+6tQ4ITqR4Q
	 SROuXp9+8C656rE/FdCRGQM8fpSlzuYe65+LVrWASf2jUtEob58INp6a1zAreu83RRHUU
	 oe3+edHDneaHcqAAiMSdfiNj+uCzoaQm4IeqWYHnnea+/7ETJXfuk9B6LrPlGvJHK8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150827;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lW3PJAaS2M6ym2geGEZxZoF64AgrNBTRw5dxhJy94Yo=;
	b=3mSZ2uawDlEu/ctSHazeaziwjX4wBUpRKFZeHDvWgzVzOOcMUeLGl/SsHN5CI4ucQpyR
	 BGhKTixt9FDSMQ4oY3aglyBH7H5SzYu0obsvRJS9pQrqZtuIZTvmCQBxFmXvrhD3euVBp
	 p9WXxBNSw108gVIeQOWhMOWx1wz7y2VvG/nCSxCnoGuTb8O8azjwni+SRTwVu6a6927KM
	 jMq5sNNwMPGDrHobluuOB0MzJCvJJzUw9UBabp8pnk0J8yBAFpFUcbr76dM9GdyMD4sy+
	 QRkLzNEtIcaz/+5YtgoD2+Ls6BAsqxle9RMlKRuhL8gUz2UIhtIMeO32JcJOM5lzs9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EEA41F01572;
	Sun, 13 Dec 2026 08:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150827;
	bh=lW3PJAaS2M6ym2geGEZxZoF64AgrNBTRw5dxhJy94Yo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ThhEKdWMAtTVly6VkswWTjyFMi0fd6FByDdrepNWf5L2Sx6yoBx5TG1hDKSl/RVLg
	 1Kna6JEYEbfxa/9QpFTYRIAStoazwIEZZqVcbzPiLwnUdwZMBp8OsVSdAdMRwpyWrG
	 9r6kjipL0Tf9YK/UBK5la9iwhyqp9zubcPDizqK7nYH+WkerLPSHTHA/iKd3CxU0VT
	 IygQpplU+Bwop3uB0FRtFX+EdeK9BaWaj/zsO5hFQ//MoaCJevrDVB4sCuirvoL1i+
	 KTGOzDFOCxBotYkP/OBkZkbfh5aBEyb+7bLwnk47NM9fY1++RbrQR9Q+CjrSzJVz2L
	 OsIpREiBA5fXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F7DD532ED;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:47 +0530
Subject: [PATCH 5/6] pmdomain: mediatek: Allow ten bus protection steps per
 domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-pmdomain-v1-5-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
In-Reply-To: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150822; l=965;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=t/rwD5NvDplo9flbBXHkHv5V9gE4ZGpLS8hz2wxO958=;
 b=9sqq7XJlBkcs1yvmrskpESSl7OCZL2WZ4Hv+yUnZpfiusdMYcMdZ2tgtd36Tw/VmR0CEvzxLZ
 MKKKe5iGLjpBk7dHr9YfRxhKQhqTGBATNlGq0QtLzYlt1QwuMbtZfQH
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

The MT6983 multimedia infrastructure domain needs ten bus protection
steps, over the INFRACFG_AO multimedia, infrastructure and EMI banks,
three more than SPM_MAX_BUS_PROT_DATA allows. Raise it to 10.

The bus protection loops skip unused entries, so the domains of the
other SoCs are not affected.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.h b/drivers/pmdomain/mediatek/mtk-pm-domains.h
index 1abc49a9bab5..ef321e3a9862 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.h
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.h
@@ -52,7 +52,7 @@
 #define PWR_STATUS_AUDIO		BIT(24)
 #define PWR_STATUS_USB			BIT(25)
 
-#define SPM_MAX_BUS_PROT_DATA		7
+#define SPM_MAX_BUS_PROT_DATA		10
 
 enum scpsys_bus_prot_flags {
 	BUS_PROT_REG_UPDATE = BIT(1),

-- 
2.56.1



