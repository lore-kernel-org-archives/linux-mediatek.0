Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFD1606A6A3
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 06:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3vwdq09d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Shs7pIK+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=; b=3vwdq09d4FpGe0
	Q5h3Xn8uijUxSj+aBo1HR6xccmNE5ufnE3Ccj4+TxrWqJPW37sfTGQ2IHNiV7k+9gSkE/K9IuQYc9
	ivQpjKX1VPQ+GKyt2wwrkP1cvhghU2y5VJrA+s+6h82LamCXieV46xBd0DL5haVHDZjVJ2J2Mwuse
	tT2CUtOLnizdWUngkDkRxnVF17fPRPTZn7RSLUuCxvVATRFTE7EIMM1fsuMZlQam9d9LJUcJlZ24V
	hIMdSewcXL8YyNOVySGCjsdLfcmXUtQghsTLDjIkwwwVR10e4u18thnyQTUrjwWI6NK0HmrWMGaTv
	JGJ/8qPnszLhSHaB62Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiy5-0000000ClPG-1Sft;
	Wed, 16 Dec 2026 06:58:29 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiy1-0000000ClMm-43GF
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 06:58:28 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so3857485e9.0
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 22:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404304; x=1798009104; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=Shs7pIK+tSUArQyVTNQtOFBDth5iYS3oSWgjrm66GdKQB3o6lhFzQv19/2PdCr66CN
         dK/57RfoY0ThQISFMVPmJ/zP+KVm0WUz01oxeaOfSPQV4GwA+qJoi4FDCLPIEkNUolrU
         15sUV1UL2O6/0Taa5ZVRnpEpaSQ/8STx6oiH9acVhSz0puNeSvxeJl+kQNVhmCW2Ms2r
         y7Wjmwzu8kZs0QR3i/FKhbS3Bodd7JZqipwRwf/DzIqpFk9q6xWKgaMhBkFzlloM/Rw1
         oUboN5wtnX5NXEGHt2Odgq14KHzASWNeK0NKBzLEp2GghZFoCK9bBWo8dhfKnVI4bsGy
         kaNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404304; x=1798009104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=LTa2DXSMc12f88eF5OcEGB/+aO0NcgheCN9Z7CGnEZXZh9EEcdb3DxUfrFpGobVwwk
         R0WSuS0wsKnOfdWZsB8w6Gia70R/VoOOZvn/fv0V2U7GwiN0KmYudgsbU6uqYZDc7Nr9
         ZoE5tyaqmiyBz7Rs8wRIYtY8gdy3HpLN/fYQtPWqqC/04SRr2ip2XDq0vOFwWCR8qjIG
         2LLGA96iOE4PzAIWfA2sQ3LBMWBJyL8gfZlqIe9NDtigcVizgO8CAS50XHKu5QyBhKwg
         6oscBoiFTwjqNv1tYoHJrrUyvLThzcDPjhlrOPbjkWwqT015X6LgawolXsCJW6ouf6Xb
         Ssug==
X-Forwarded-Encrypted: i=1; AL+hErHIFrdc6/MYSsbS/LZoimrypMemkJ3pm73B0FH2gzP7k+XNKDOIMIZpn5IJFxeBNHqALOtbCxl/UmYKs7dQzw==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8Puoa7tmLoM9W3xDggOoOeGELa2Ja85Zn9NSqRoVb/uZeHbuf
	fvOV02iV6fTz+c+4dJVk493qtgbh5G31MIb9j5QJF1nuI6i+EiuvHAsI
X-Gm-Gg: AZFdTZd7/willRmAGO0YgzLPYbpqBTuro965IaMKU/XRYYGE1133H2upLWuFL+NI7Mb
	w47gH6vjUJ7M29CxMbI859YOHfMmFU1t8Uk1c+omVNm+GutTW2yvVF9MsHp/v4KHJ3kSKXeKSg4
	e8aqxMYvqVRGqKA7ciZCKPh6OAOnxGnTwYT/jsdkBpzcEYwScrpTZk+VT7kdp1HVdcZAL7UGxet
	gs1D1kI5hpkWmZLyq9RfU7JNPfILIwoCWg3QV1VynClvuuoswk8SHfz2YT26l5zkmuli8L7Z8Jw
	jdwOVQu7qyQbYTEzw0WU8n8tbu7eyn8UsXXldJ9unjoM/jx0HPW/nn0JVHhI2Wyxb7D/DmWq1kb
	h8kgANcB5hIafUtvgRzcFCcy9dNh/QfkKST20eruPvii/NrJgvUluPH6As6nP7Cus0vHl78Fc26
	CskyMvAXZn9jh8+dYeICFByuaf7Fs5W4w+yvEOxJ012F37TGSNWdLxzVdHKJWASBbVKbXH2lEJA
	/uVizTuJto3ELN484T7ZSX4RtVK5pPduckPJjTiw45J1lTiV9Pl99L5R8gifoTwH8FEe5ezigVi
	LBuwCWdp79OkObd/bQapxHf4q5fTv2uBX5YlucTdKVuGYXH4Xu9YhAUFIBnEXbYVXlZ/1QKKLVF
	f06t1fG07c9MRgOYooC8UEeKyvzqe7hzQ9/RXhuXS9KZhinakFLa6ZPs=
X-Received: by 2002:a05:600c:198f:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bd92d0a3camr30061735e9.15.1797404304088;
        Tue, 15 Dec 2026 22:58:24 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:23 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v8 1/7] net: phy: mediatek: export __mtk_tr_write
Date: Wed, 16 Dec 2026 07:58:05 +0100
Message-ID: <20261216065812.1788737-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_225826_601829_6BDCB8D6 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export __mtk_tr_write to directly write to debug register.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/mediatek/mtk-phy-lib.c | 5 +++--
 drivers/net/phy/mediatek/mtk.h         | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/mediatek/mtk-phy-lib.c b/drivers/net/phy/mediatek/mtk-phy-lib.c
index 4c4eca870bde..3e4fb899a85b 100644
--- a/drivers/net/phy/mediatek/mtk-phy-lib.c
+++ b/drivers/net/phy/mediatek/mtk-phy-lib.c
@@ -36,8 +36,8 @@ static void __mtk_tr_read(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		*tr_high, *tr_low);
 }
 
-static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-			   u8 data_addr, u32 tr_data)
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data)
 {
 	__phy_write(phydev, 0x11, tr_data & 0xffff);
 	__phy_write(phydev, 0x12, tr_data >> 16);
@@ -45,6 +45,7 @@ static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		tr_data >> 16, tr_data & 0xffff);
 	__mtk_tr_access(phydev, false, ch_addr, node_addr, data_addr);
 }
+EXPORT_SYMBOL_GPL(__mtk_tr_write);
 
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set)
diff --git a/drivers/net/phy/mediatek/mtk.h b/drivers/net/phy/mediatek/mtk.h
index 79e09727b81b..3565e39b96a8 100644
--- a/drivers/net/phy/mediatek/mtk.h
+++ b/drivers/net/phy/mediatek/mtk.h
@@ -72,6 +72,8 @@ struct mtk_socphy_priv {
 	unsigned long		led_state;
 };
 
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data);
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set);
 void mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-- 
2.55.0


