Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362F8606A690
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 22:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yJv8qNnx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYiw7T0J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QUJBO/uGwjaatkdT3zonMk3mIXkSz6+v7DO7RB/ELOQ=; b=yJv8qNnxG3iKGHe727eIvY9ZJ/
	9njoVleEqH+CgItuck5hq6XDg8y+iPn4rkxtYjDe2Qq6G5NTROANJSEs6ifs3xUVhjCwMHoav3hOC
	Tily7KT14F5T7/85tR/Go6LSxuzXivnMpcwN6/pdJRinYpl02b5si5ic8QLE+NUWtzMN6+0e1riH7
	FzvqImzbh3U6prREd+H7S260VCUqtNT/ggtlzLQb+auAYgILBnAxmTjFYQW2sVZasubpL0+hZApCd
	23A8mJTqIwEi0i1jWLt1ZOZQ+nY3NRrSG299vJJHCBH8iGk1/4BePkXFdDDlrvUD5p+PbII6VRahE
	YM0MVKgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xig2o-00000004jWf-2jwc;
	Tue, 29 Dec 2026 22:51:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xig2n-00000004jWW-1gpu
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 22:51:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C4B1A43524;
	Tue, 29 Dec 2026 22:51:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798584708;
	b=dlYjr+dUvw0o2K8hEm+NQNvjU+Ci5HIml71V1VNSp+PK7+srZMUefo3mwJCAzFzzE4jW
	 2c/5QOL6DAqonCtjwHZ2kRD17PCl6upShNLq25mA+NwLMryiK6vg9Z95Jp7FB29ILwMTv
	 6fB2ZFkklsgkFStglvP94wEddH+WhCtVzKYSnJWULF4j474QGIOtEVGXa1iYKedGOmk9F
	 KqcRUjrATd6slagKY38szLKBhohirFIVhVg1R8HBpU+YLhJPZZ12m/KySwtphkHO2gdNG
	 Nj3RAQphxs/vTnQKeR2Rft7iuUtC/ugngLd39pnZm1yHGVzfo8xe/XN7HK4ZPhATnzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798584708;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUJBO/uGwjaatkdT3zonMk3mIXkSz6+v7DO7RB/ELOQ=;
	b=zFuWQZCQwblZORvj/e5vUWOFm2f7gvwaLmJrLHoLMUSkiJkFjbkeUI67BfgEFYO3J4uM
	 baQeec0RVDMtm7wBOHGEdrqVSCQCFvTmBxru+LSGR2sHwmUoYS5YpVV7MjHxa0YZuH+ts
	 TcH91bockcoTKvXcbA+jWfnCHmjTiuk6pHCp/y30NgfA7UCA4rja8w77Pd5vEdJvv1Pxx
	 bP2MEhtQ42+MKgfZFIDyYcuU7b/0vGI/nmWBWg+s2VK7iwKwRVq6PFqYmRFOj07H2lOoK
	 wlZx9g076N1RbYgEGgwRdrRnrhOB5dIZO6et5wjBs7cus9f1V+LEAqJpVUpFjNXBLfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B50E1F000D9;
	Tue, 29 Dec 2026 22:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584708;
	bh=QUJBO/uGwjaatkdT3zonMk3mIXkSz6+v7DO7RB/ELOQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cYiw7T0JK3CpZfzeAlG3k3lEYhs6A6TwBB9x+WDFNuouGA1Q4r1wG2QnPt1AZq1Hi
	 WssRMXps5SQWeD70BO5htRSWgw24y9UJ6gfrXas5AaN0bsM+CQQKcDFMre66/339tE
	 /XEbOpwAbbtDuCJGJ/r79sI/WSS65qLc8ESPngW29P01MYlE6mlaV7e6qfNSjBrS5d
	 ix3dyIroszX90xjRe/EjgC78aCWLyUfNj/gcwOMbDJkjWyV1k74/L6f4BOotLZVuXI
	 AvtUiwkXep7DzkTWE1KLj86bkCdS+VJ/INyVkxZR+YVL6pBzmGED4ksidmKTn+BkEk
	 asKNjHqNEI0yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD260588F2;
	Tue, 29 Dec 2026 22:51:47 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 23:51:46 +0100
Subject: [PATCH mt76] wifi: mt76: mt7996: keep the bitrate mask over a full
 chip reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-mt7996-bitrate-v1-1-2337ddb13625@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WAaYTReRVwk6cSOYJRMFKH07
 iZ1+R7v/wWUi7DCeVig8EdUnrnBuBsgzj7fGGVqDNZYGq11+KhH5wiD1OIrIxlDB2J7SslDG70
 KJ/luhxdoLcH1b/Ud7hxr/+pd8MoYis9x7iqHab/V6/oDBRoRE5MAAAA=
X-Change-ID: 20261229-mt7996-bitrate-600636e28ffa
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798584707; l=3488;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=L3MYFoGo5jsYxp6vfgo4j5ra0dQKf0hgYHxrS9FBoR0=;
 b=5y8kkxu6X2kZR5xZX9FCj83I86XTNqbnFsPXKOJEPmFIBEOUPiWDCwOXA0dXwH2YAjrbMqo/1
 XpruyeaXFLuAp+3UNTuJwH2H3+06v4cj8HtVgZ9AjIcD4+35D9Qk6J0
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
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
Reply-To: achterin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Krapp <achterin@gmail.com>

After a full chip reset, mac80211 adds the interfaces again, but does not
call set_bitrate_mask() again. The driver still has the mask, but
mt7996_vif_link_add() overwrites it with the default. Rates set with
"iw dev <interface> set bitrates" are lost, and nothing reports it.

Set the default mask of the default link only when a new interface is
added. mac80211 clears the driver data when it removes an interface, but
not when it restarts the hardware, so the mvif pointer of the default link
is only unset for a new interface.

Fixes: 27015b6fbcca ("wifi: mt76: mt7996: enable full system reset support")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug, write the fix and run the test
below on my router. I reviewed the patch and the results.

Tested on an ASUS RT-BE59 (MT7991AV, PCI ID 14c3:7992), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and mac80211,
with small changes to make it build and load there, and changes to the
thermal code from an earlier test.

TX rate to an HE client on 5 GHz (20 MHz), limited with
"iw dev <interface> set bitrates he-mcs-5 1:3":

                                 without the fix    with the fix
  limit set                      86 Mbit/s, NSS 1   86 Mbit/s, NSS 1
  client reconnected             86 Mbit/s, NSS 1   86 Mbit/s, NSS 1
  full chip reset                287 Mbit/s, NSS 2  86 Mbit/s, NSS 1
  limit removed                  287 Mbit/s, NSS 2  287 Mbit/s, NSS 2

With the fix, a new interface still starts without a limit after 5 GHz was
stopped and started. In 10 more resets with each driver, the limit was
always lost without the fix and always kept with it.

The driver sends at MCS 7 instead of the requested MCS 3, with and without
this patch. openwrt/mt76 commit daf5542176ae changes how a single fixed
rate is sent, and with that driver the client gets MCS 3.

I did not test MLO. mt7915_add_interface() sets the default mask in the
same way, so mt7915 looks affected as well. I left it unchanged because I
have not tested it.
---
 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3cea..4b53d34fd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -496,7 +496,8 @@ int mt7996_vif_link_add(struct mt76_phy *mphy, struct ieee80211_vif *vif,
 	else
 		mlink->basic_rates_idx = MT7996_BASIC_RATES_TBL;
 
-	mt7996_init_bitrate_mask(vif, link);
+	if (link != &mvif->deflink)
+		mt7996_init_bitrate_mask(vif, link);
 
 	mt7996_mcu_add_bss_info(phy, vif, link_conf, mlink, msta_link, true);
 	/* defer the first STA_REC of BMC entry to BSS_CHANGED_BSSID for STA
@@ -715,6 +716,12 @@ static int mt7996_add_interface(struct ieee80211_hw *hw,
 		}
 	}
 
+	/* a hardware restart adds the interface again without a remove, and
+	 * mac80211 does not set the bitrate mask again
+	 */
+	if (!mvif->deflink.mt76.mvif)
+		mt7996_init_bitrate_mask(vif, &mvif->deflink);
+
 	mt76_vif_init(vif, &mvif->mt76);
 
 	vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261229-mt7996-bitrate-600636e28ffa

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



